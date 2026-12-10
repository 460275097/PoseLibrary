# ============================================================
# APK 隐私/署名静态扫描
#   扫描 dex、resources.arsc、AndroidManifest、签名证书、assets、so
#   输出：控制台摘要 + 报告（Markdown/CSV）
# 用法：
#   powershell -File tools\scan_apk_privacy.ps1
#   powershell -File tools\scan_apk_privacy.ps1 -Apk "C:\path\app.apk" -OutDir "C:\PoseLibDev\build"
# ============================================================
param(
    [string]$Apk = "",
    [string]$OutDir = "C:\PoseLibDev\build",
    [int]$MaxSamples = 8
)
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression.FileSystem

# ---------- 工具链定位 ----------
$DEV = "C:\PoseLibDev"
$BT = (Get-ChildItem $DEV -Recurse -Filter "aapt2.exe" -ErrorAction SilentlyContinue |
    Select-Object -First 1).Directory.FullName
$JDK = (Get-ChildItem $DEV -Directory | Where-Object { Test-Path "$($_.FullName)\bin\java.exe" } |
    Select-Object -First 1).FullName
if (-not $Apk) {
    $Apk = (Get-ChildItem "$DEV\build" -Filter "*.apk" |
        Where-Object { $_.Name -notmatch 'unsigned|aligned|base' } |
        Sort-Object LastWriteTime -Descending | Select-Object -First 1).FullName
}
if (-not $Apk -or -not (Test-Path $Apk)) { throw "APK not found" }
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
$stamp = Get-Date -Format "yyyyMMdd_HHmmss"
$mdPath = Join-Path $OutDir "隐私扫描报告_$stamp.md"
$csvPath = Join-Path $OutDir "隐私扫描明细_$stamp.csv"

Write-Host "扫描目标: $Apk"

# ---------- 检测规则 ----------
$RULES = @(
    @{ id = "EMAIL";   desc = "邮箱地址";        re = '[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}' },
    @{ id = "PHONE";   desc = "手机号";          re = '(?<!\d)1[3-9]\d{9}(?!\d)' },
    @{ id = "AUTHOR";  desc = "作者字样";        re = '作者\s*[:：]|@author|作者[:：]?\s*[A-Za-z\u4e00-\u9fa5]{2,6}' },
    @{ id = "COPYRIGHT"; desc = "版权署名";      re = '(?i)copyright\s*(\(c\)|©)?\s*\d{0,4}|©\s*\d{0,4}|版权所有|All rights reserved' },
    @{ id = "CONTACT"; desc = "联系方式字样";    re = '(?i)\b(wechat|weixin|qq|tel|phone)\b\s*[:：]\s*\S{3,}|微信\s*[:：]\s*\S{3,}|(联系方式|邮箱)\s*[:：]\s*\S{3,}' },
    @{ id = "PERSONAL_HOME"; desc = "疑似个人主页/仓库"; re = '(?i)https?://(www\.)?(github|gitee|gitlab|weibo|zhihu|twitter|x|jianshu|csdn|blog)\.(com|cn|net|me)/[A-Za-z0-9_\-\.]+' }
)
$URL_RE = 'https?://[A-Za-z0-9\-._~:/?#\[\]@!$&''()*+,;=%]+'

function Get-Hits([string]$text, [string]$source) {
    $out = @()
    foreach ($r in $RULES) {
        foreach ($m in [regex]::Matches($text, $r.re)) {
            $v = $m.Value.Trim()
            if ($v.Length -lt 3) { continue }
            $out += [pscustomobject]@{ Source = $source; Rule = $r.id; Desc = $r.desc; Value = $v }
        }
    }
    return $out
}

function Read-EntryText($zip, [string]$name, [string]$enc = "utf8") {
    $e = $zip.GetEntry($name)
    if (-not $e) { return "" }
    $ms = New-Object System.IO.MemoryStream
    $s = $e.Open(); $s.CopyTo($ms); $s.Dispose()
    $b = $ms.ToArray(); $ms.Dispose()
    if ($enc -eq "latin1") { return [Text.Encoding]::Latin1.GetString($b) }
    return [Text.Encoding]::UTF8.GetString($b)
}

$findings = New-Object System.Collections.ArrayList
$urls = New-Object System.Collections.ArrayList
$certLines = @()
$manifestLines = @()
$sectionStats = [ordered]@{}

$zip = [System.IO.Compression.ZipFile]::OpenRead($Apk)
try {
    # ---------- 1. 签名证书 DN ----------
    Write-Host "`n[1/6] 解析签名证书..."
    $apksigner = "$JDK\bin\java.exe"
    $certOut = & $apksigner -cp "$BT\lib\apksigner.jar" com.android.apksigner.ApkSignerTool verify `
        --print-certs $Apk 2>&1 | Out-String
    $certLines = $certOut -split "`r?`n" | Where-Object { $_ -match 'DN|digest|Signer' }
    $dn = ($certOut -split "`r?`n" | Where-Object { $_ -match 'certificate DN' } | Select-Object -First 1)
    if ($dn) { $dn = $dn.Substring($dn.IndexOf(':') + 1).Trim() }
    $generic = @('android release', 'release', 'app', 'mobile', 'unknown', 'na', 'n/a', 'cn',
                 'android', 'poselib', 'android app', 'mobile app')
    $dnRisk = @()
    if ($dn) {
        foreach ($kv in ($dn -split ',')) {
            $p = $kv.Trim().Split('=', 2)
            if ($p.Count -lt 2) { continue }
            $k = $p[0].Trim(); $v = $p[1].Trim()
            if ($v -and ($generic -notcontains $v.ToLower())) { $dnRisk += "$k=$v" }
        }
    }
    $certOK = ($dnRisk.Count -eq 0)
    $sectionStats["证书"] = if ($certOK) { "PASS" } else { "CHECK" }

    # ---------- 2. 清单 ----------
    Write-Host "[2/6] 解析 AndroidManifest..."
    $mfTmp = Join-Path $OutDir "..\build\_scan_manifest.xml"
    $mfEntry = $zip.GetEntry("AndroidManifest.xml")
    $mfMs = New-Object System.IO.MemoryStream
    $ms2 = $mfEntry.Open(); $ms2.CopyTo($mfMs); $ms2.Dispose()
    [IO.File]::WriteAllBytes($mfTmp, $mfMs.ToArray()); $mfMs.Dispose()
    $aapt2 = "$BT\aapt2.exe"
    $tree = & $aapt2 dump xmltree --file AndroidManifest.xml $Apk 2>&1 | Out-String
    Remove-Item -LiteralPath $mfTmp -Force -ErrorAction SilentlyContinue
    $metaKeys = [regex]::Matches($tree, 'android:name\(0x[0-9a-f]+\)="([^"]+)"\s*\n\s*A: ([^=]+)=') |
        ForEach-Object { "$($_.Groups[1].Value) -> $($_.Groups[2].Value)" }
    $badMeta = $metaKeys | Where-Object { $_ -match '(?i)author|copyright|developer|owner|contact|email' }
    if ($badMeta) {
        foreach ($b in $badMeta) {
            [void]$findings.Add([pscustomobject]@{ Source = "AndroidManifest/meta-data"; Rule = "META"; Desc = "自定义作者类 meta"; Value = $b })
        }
        $sectionStats["清单"] = "FAIL"
    } else { $sectionStats["清单"] = "PASS" }
    $manifestLines = $metaKeys

    # ---------- 3. dex 字符串 ----------
    Write-Host "[3/6] 提取 dex 字符串..."
    $dexNames = $zip.Entries | Where-Object { $_.FullName -match '^classes\d*\.dex$' } | ForEach-Object { $_.FullName }
    $dexHit = 0
    foreach ($dn2 in $dexNames) {
        $txt = Read-EntryText $zip $dn2 "utf8"
        $h = Get-Hits $txt "$dn2"
        foreach ($x in $h) { [void]$findings.Add($x); $dexHit++ }
        foreach ($u in [regex]::Matches($txt, $URL_RE)) { [void]$urls.Add([pscustomobject]@{ Source = $dn2; Value = $u.Value }) }
    }
    $sectionStats["dex 字符串"] = if ($dexHit -eq 0) { "PASS" } else { "CHECK($dexHit)" }

    # ---------- 4. resources.arsc ----------
    Write-Host "[4/6] 提取资源字符串..."
    $arsc = Read-EntryText $zip "resources.arsc" "utf8"
    $arscHits = Get-Hits $arsc "resources.arsc"
    foreach ($x in $arscHits) { [void]$findings.Add($x) }
    $sectionStats["资源表"] = if ($arscHits.Count -eq 0) { "PASS" } else { "CHECK($($arscHits.Count))" }

    # ---------- 5. assets ----------
    Write-Host "[5/6] 扫描 assets（文本 + 图片 EXIF）..."
    $assetsText = 0; $exif = @{}
    $sampleAssets = @()
    foreach ($e in $zip.Entries) {
        if ($e.FullName -notlike 'assets/*') { continue }
        if ($e.FullName.EndsWith('/')) { continue }
        $lower = $e.FullName.ToLower()
        if ($lower -match '\.(json|txt|html|htm|xml|js|css|md|properties|conf)$') {
            $assetsText++
            $t = Read-EntryText $zip $e.FullName "utf8"
            $h = Get-Hits $t $e.FullName
            foreach ($x in $h) { [void]$findings.Add($x) }
            foreach ($u in [regex]::Matches($t, $URL_RE)) { [void]$urls.Add([pscustomobject]@{ Source = $e.FullName; Value = $u.Value }) }
        }
        elseif ($lower -match '\.(jpg|jpeg|png)$') {
            $ms3 = New-Object System.IO.MemoryStream
            $s3 = $e.Open(); $s3.CopyTo($ms3); $s3.Dispose()
            $bytes = $ms3.ToArray(); $ms3.Dispose()
            $head = $bytes[0..([Math]::Min(131071, $bytes.Length - 1))]
            $ascii = [Text.Encoding]::Latin1.GetString($head)
            foreach ($tag in @('Artist', 'Copyright', 'XPComment', 'XPAuthor', 'ImageDescription', 'OwnerName')) {
                if ($ascii.Contains($tag)) {
                    $exif[$tag] = 1 + ($exif[$tag] | ForEach-Object { $_ })
                    if ($exif[$tag] -le 3) { $sampleAssets += "$($e.FullName) [$tag]" }
                }
            }
        }
    }
    $sectionStats["assets"] = if ($findings.Where({ $_.Source -like 'assets/*' }).Count -eq 0) { "PASS" } else { "CHECK" }

    # ---------- 6. so 字符串表 ----------
    Write-Host "[6/6] 扫描 so 字符串表..."
    $soHits = 0
    foreach ($e in $zip.Entries) {
        if ($e.FullName -notmatch '^lib/.*\.so$') { continue }
        $t = Read-EntryText $zip $e.FullName "latin1"
        $h = Get-Hits $t $e.FullName
        foreach ($x in $h) { [void]$findings.Add($x); $soHits++ }
    }
    $sectionStats["so"] = if ($soHits -eq 0) { "PASS" } else { "CHECK($soHits)" }
}
finally {
    $zip.Dispose()
}

# ---------- 输出 ----------
$findings | Export-Csv -LiteralPath $csvPath -NoTypeInformation -Encoding UTF8

$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine("# APK 隐私 / 署名静态扫描报告")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("- 扫描时间：$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')")
[void]$sb.AppendLine("- 目标文件：$Apk")
[void]$sb.AppendLine("- 文件大小：$([math]::Round((Get-Item $Apk).Length / 1MB, 1)) MB")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("## 一、结论")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("| 检查项 | 结果 |")
[void]$sb.AppendLine("|---|---|")
foreach ($k in $sectionStats.Keys) { [void]$sb.AppendLine("| $k | $($sectionStats[$k]) |") }
[void]$sb.AppendLine("| 命中总数 | $($findings.Count) |")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("## 二、签名证书")
[void]$sb.AppendLine("")
[void]$sb.AppendLine('```')
foreach ($l in $certLines) { [void]$sb.AppendLine($l) }
[void]$sb.AppendLine('```')
[void]$sb.AppendLine("")
[void]$sb.AppendLine("- 主题 DN：$(if ($dn) { $dn } else { '未解析到' })")
[void]$sb.AppendLine("- 非通用字段：$(if ($dnRisk.Count -eq 0) { '无（已是匿名证书）' } else { ($dnRisk -join '；') })")
[void]$sb.AppendLine("- 匿名化建议：CN/OU/O/L/ST 只保留通用词（如 CN=Android Release, OU=Mobile, O=App, L=Unknown, ST=Unknown），不要出现姓名、公司、城市；更换证书后签名指纹会变，老用户需卸载旧版再装。")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("## 三、清单 meta-data")
[void]$sb.AppendLine("")
if ($manifestLines.Count -eq 0) { [void]$sb.AppendLine("（未解析到 meta-data 键值）") }
else {
    [void]$sb.AppendLine("| meta-data / 属性 | 值 |")
    [void]$sb.AppendLine("|---|---|")
    foreach ($m in $manifestLines) { [void]$sb.AppendLine("| $m |") }
}
[void]$sb.AppendLine("")
[void]$sb.AppendLine("## 四、敏感命中明细")
[void]$sb.AppendLine("")
if ($findings.Count -eq 0) {
    [void]$sb.AppendLine("未发现邮箱、手机号、作者字样、版权署名、个人主页等命中。")
} else {
    [void]$sb.AppendLine("| 位置 | 类型 | 命中内容 |")
    [void]$sb.AppendLine("|---|---|---|")
    foreach ($f in ($findings | Select-Object -First 200)) {
        [void]$sb.AppendLine("| $($f.Source) | $($f.Rule) | $($f.Value -replace '\|', '/') |")
    }
    if ($findings.Count -gt 200) { [void]$sb.AppendLine("| … | … | 其余 $($findings.Count - 200) 条见 CSV |") }
}
[void]$sb.AppendLine("")
[void]$sb.AppendLine("## 五、图片元数据")
[void]$sb.AppendLine("")
if ($exif.Keys.Count -eq 0) {
    [void]$sb.AppendLine("图片中未发现 Artist / Copyright / XPComment 等作者标签。")
} else {
    foreach ($k in $exif.Keys) { [void]$sb.AppendLine("- $k：$($exif[$k]) 张") }
    [void]$sb.AppendLine("")
    [void]$sb.AppendLine("说明：这些多为相机/手机厂商写入的色彩配置文件版权串（如 Apple Inc.、Xiaomi Communications），不是个人署名；如需彻底清除可用 tools/strip_exif.py，但会影响厂商色彩描述。")
    [void]$sb.AppendLine("")
    [void]$sb.AppendLine("样例：")
    foreach ($s in ($sampleAssets | Select-Object -First $MaxSamples)) { [void]$sb.AppendLine("- $s") }
}
[void]$sb.AppendLine("")
[void]$sb.AppendLine("## 六、链接清单（人工复核）")
[void]$sb.AppendLine("")
$uniqUrls = $urls | Sort-Object Value -Unique
if ($uniqUrls.Count -eq 0) { [void]$sb.AppendLine("无") }
else {
    foreach ($u in $uniqUrls) { [void]$sb.AppendLine("- $($u.Value)  （$($u.Source)）") }
}
[void]$sb.AppendLine("")
[void]$sb.AppendLine("> 自动扫描只能覆盖可打印字符串与标准元数据；自定义加密串、隐写图片不在范围内。")

Set-Content -LiteralPath $mdPath -Value $sb.ToString() -Encoding UTF8

Write-Host "`n===== 结果 ====="
foreach ($k in $sectionStats.Keys) { Write-Host ("{0,-12} {1}" -f $k, $sectionStats[$k]) }
Write-Host ("命中总数     {0}" -f $findings.Count)
Write-Host "报告: $mdPath"
Write-Host "明细: $csvPath"
