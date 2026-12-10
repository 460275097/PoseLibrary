<p align="center">
  <img src="docs/icon.png" width="132" alt="美拍姿势库">
</p>

<h1 align="center">美拍姿势库</h1>

<p align="center"><b>告别拍照尴尬，记录每一次美好！</b></p>

<p align="center">
  中文 | <a href="README.en.md">English</a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Android-5.0%2B-3DDC84?logo=android&logoColor=white" alt="Android 5.0+">
  <img src="https://img.shields.io/badge/Java-8-orange" alt="Java 8">
  <img src="https://img.shields.io/badge/version-1.0.20-blue" alt="version 1.0.20">
  <img src="https://img.shields.io/badge/license-仅供个人学习-lightgrey" alt="仅供个人学习">
</p>

---

## 项目简介

**美拍姿势库**是一个纯离线的安卓拍照姿势参考 App，给不会摆姿势、一面对镜头就容易僵住的人使用。打开软件挑一张参考图，照着画面里的人物站位、手部动作、机位高度和人物占屏比例摆好，按下快门就行。

只发布并维护安卓版，不做 iOS / 苹果工程与 IPA。

- 当前版本：**V1.0.20**（versionCode `1020`）
- 包名：`com.poselib.app`
- 内置图库：**1635 张**姿势原图、**23 个一级分类**、25 张分类封面、8 张技巧配图
- 安装包体积：约 **289 MB**（图片全内置，因此体积较大）
- 最低系统：Android 5.0（API 21），竖屏使用

## 界面预览

<table>
  <tr>
    <td align="center" width="33%"><img src="docs/screenshots/home.jpg" width="240" alt="首页"><br><sub>首页：快捷入口 + 快速分类 / 目录分类，三宫格封面</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/grid.jpg" width="240" alt="分类宫格"><br><sub>分类宫格：一行 2 张，点开看原图与拍摄提示</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/sidebar.jpg" width="240" alt="侧边栏"><br><sub>侧边栏：收藏 / 常看 / 打卡 / 学会，拍照技巧与全部目录</sub></td>
  </tr>
  <tr>
    <td align="center" width="33%"><img src="docs/screenshots/categories.jpg" width="240" alt="全部目录"><br><sub>全部目录：23 个一级分类，可逐级展开看张数</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/tips.jpg" width="240" alt="拍照技巧"><br><sub>拍照技巧：8 个图文主题，手机拍人像与 AI 修图流程</sub></td>
    <td align="center" width="33%"></td>
  </tr>
</table>

## 安装包下载

> 仅提供安卓安装包，图片全内置，当前版本约 289 MB。

- 百度网盘：[美拍姿势库](https://pan.baidu.com/s/5gZ0hq4QQPHVSmFj_XYwnnA)

链接失效可在 Issues 里说一声。

## 功能特性

### 看图与分类

- **快速分类 / 目录分类**双入口，默认展示快速分类；两组分类独立排序、独立隐藏，都可在标题栏恢复显示。
- 首页一行三宫格展示分类封面；分类页宫格列数可在 **2 / 3 / 4 / 5 / 6** 列之间切换，默认 2 列。
- 图片原图直读，不压缩、不生成缩略图；网格按需采样解码，点开大图再加载高清，相邻图片预加载。
- 大图页支持左右横滑换图、双指缩放、双击放大 / 还原；未放大时横滑切图，放大后横滑为拖动看细节。
- 大图底部 6 个键：收藏、镜像、学会、保存、分享、删除。镜像可左右翻转，方便对着镜子摆。
- 每张图下方只保留「提示」和一句话拍摄技巧，没有难度星级、没有倒计时。

### 学习与数据

- 收藏、最近浏览、已学会三个独立清单；最近浏览最多保留 **20 条**。
- 每日打卡，记录今天是否来过和连续打卡天数。
- 「我的」数据页：浏览张数、收藏总数、最常看分类、放大查看次数、累计使用时长、单次最长浏览、已学会数量。
- 活跃分由浏览、学会、连续打卡、使用时长和反馈条数共同计算。
- 匿名统计打开次数、使用人数和大致排名，本机只存随机匿名 ID。

### 内容与工具

- **随机一张**：只从单人、户外场景、室内场景、照片风格、镜头角度、场景用途 6 个分类中抽取。
- **搜索**：支持按分类名和图片标题查找。
- **拍照技巧**：8 个图文主题，覆盖数码相机、安卓手机、AI 修图、参数设置、苹果手机、华为、OPPO、荣耀。
- **临拍技巧**：开拍前六步核对镜头、辅助线、氛围引导、占屏比例、机位角度、快门和后期微调。
- **AI 修图软件推荐**：侧栏默认折叠，点标题才展开；条目只复制官网或下载链接，不自动跳转。
- **反馈**：文字 + 可选配图 + 可选联系方式，自动带版本号；提交后联网上传，审核通过后才公开。
- **设置**：文字大小、深色模式、默认镜像、宫格列数全部内联展示，可一键恢复默认。
- 首页右下角悬浮快捷栏：侧边栏、收藏、最近浏览、设置。

## 图库分类

当前 23 个一级分类：

儿童亲子、单人、双人、古装、场景用途、多人、室内场景、小众特色、引导话术、录像技巧、户外场景、手部动作、摄像参数、文艺治愈、模特、照片风格、甜妹可爱、男生、艾寿花甲、身材适配、运动、通勤日常、镜头角度。

## 技术栈

| 项目 | 说明 |
|---|---|
| 开发语言 | Java 8，无 Kotlin |
| 构建方式 | 默认 `build.ps1`：`aapt2` + `javac` + `R8` + `zipalign` + `apksigner`；另附等价 `build.gradle` 供 Gradle 迁移 |
| 混淆 | R8，非组件类全部改名、压平包结构、去掉行号与源码文件名 |
| UI 实现 | 纯代码构建 View，无业务 XML 布局，无第三方 UI 库 |
| 网络请求 | `HttpURLConnection` + `org.json`，无 Retrofit / OkHttp |
| 最低版本 | Android 5.0（API 21），targetSdk 30 |

## 目录结构

```text
PoseLibApp/
├─ AndroidManifest.xml              清单：竖屏、10 个 Activity + 1 个分享 Provider
├─ build.ps1                        Windows 打包脚本：版本递增、编译、R8 混淆、对齐、签名
├─ build.gradle                     等价的 Gradle 配置（含 sanitizePrivacy 任务）
├─ java/com/poselib/app/            Java 源文件
│  ├─ App / Prefs / Ui / BaseActivity
│  ├─ Library / Img / Thumbs / Sources
│  ├─ CategoryActivity / GridActivity
│  ├─ ViewerActivity / PagerView / ZoomImageView
│  ├─ SideNav / GridOverlay
│  ├─ Store / UserStore / Cloud
│  ├─ StatsActivity / TipsActivity / ShootTipsActivity
│  ├─ SearchActivity / AboutActivity
│  └─ FeedbackActivity / AdminActivity / ShareProvider
├─ res/                             五档 mipmap 图标
├─ assets/
│  ├─ library.json                  图库索引：分类树、快速分类、目录分类、随机池、总数
│  ├─ tips.json                     拍照技巧主题索引
│  ├─ lib/                          姿势原图（Git LFS）
│  ├─ covers/                       分类封面（Git LFS）
│  └─ tips/                         技巧配图（Git LFS）
├─ tools/
│  ├─ build_assets.py               扫描素材库、拷贝原图、生成索引与封面
│  ├─ prune_icc_images.py           剔除带厂商 ICC 版权串的图片并重算索引
│  ├─ exclude_images.json           单图剔除清单
│  ├─ make_icons.py                 图标裁切与五档尺寸输出
│  ├─ proguard-anon.pro             R8 混淆规则
│  ├─ scan_apk_privacy.ps1          APK 隐私 / 署名静态扫描
│  ├─ tips_pose.json                叶子分类一句话技巧
│  └─ version.txt / versioncode.txt 当前版本号
└─ docs/                            说明文档配图
   ├─ icon.png                       README 使用的应用图标
   └─ screenshots/                   README「界面预览」截图
```

## 本地构建

### 环境要求

- Windows 10/11 + PowerShell 7
- JDK 17
- Android SDK Build-Tools：`aapt2`、`d8`（含 R8）、`zipalign`、`apksigner`
- `android.jar`
- Python 3 + Pillow

### 构建步骤

1. 修改 `build.ps1` 开头的本机路径，指向自己的 JDK、Build-Tools 和 `android.jar`。
2. 修改 `tools/build_assets.py` 顶部的 `SRC`，指向自己的素材库根目录。
3. 重建图片资源与索引：

   ```powershell
   python tools\build_assets.py
   ```

   脚本按目录生成分类树，原图直接拷到 `assets/lib`，不压缩、不生成缩略图；同时剔除超过 2000 万像素的大图、长宽比 ≥ 2.8 的超长图，以及 `exclude_images.json` 里登记的图。

4. 打包签名：

   ```powershell
   powershell -ExecutionPolicy Bypass -File build.ps1
   ```

   脚本自动递增版本号、写 Manifest、编译资源与 Java、R8 混淆、修正 Windows 下 assets 反斜杠路径、对齐并签名，输出 `美拍姿势库V<版本>.apk`。

   需要排查混淆问题时加 `-NoObfuscate` 退回 d8 不混淆。

### 替换自己的图库

把图片按「一级分类 / 二级分类 / 文件名.jpg」放进 `SRC`，再调整 `tools/build_assets.py` 里的：

- `HOME`：快速分类展示项与封面顺序
- `CATALOG`：目录分类展示项与封面映射
- `RANDOM`：随机池允许的分类
- `MAX_MP` / `MAX_RATIO`：超大图与超长图剔除门槛

重新运行建库脚本即可自动生成索引和封面。

## 隐私说明

- 收藏、学会、历史、打卡和本机统计只保存在本机，不登录、不建账号、不上传。
- 使用人数和排名基于本机随机生成的匿名 ID 估算，不收集手机号、照片或个人身份信息。
- 反馈提交文字、版本号和可选联系方式；联系方式仅后台可见，审核通过后才公开显示。
- 反馈走免费公共通道，长期留存能力有限。

## 已知限制

- 使用人数与排名由公共通道内匿名注册消息去重估算，不是服务端权威排行榜。
- 反馈通道为免费公共中转，需要永久存档得自建后端。
- 仅支持竖屏，`targetSdk 30`。
- 第三方网盘或下载链接可能失效，可在 Issues 反馈。

## 版权声明

**本项目仅供个人学习与拍照参考，禁止任何形式的商业使用。**

- 软件本体、代码与整理后的索引：仅供个人学习、研究与自用，**禁止商用**，禁止二次打包售卖、禁止上架应用商店牟利、禁止任何付费分发。
- 姿势图片版权归原作者所有，本项目不主张图片版权，仅作姿势学习参考；如权利人认为内容侵权，可在 Issues 或应用内「反馈」说明图片编号，核实后立即删除。
- 转载、引用请注明出处，且不得用于商业用途。
- 签名证书、密钥与 `keystore.properties` 不入库。

## 更新日志

### V1.0.20

- 剔除 89 张带厂商 ICC 版权串（Apple / Xiaomi / HP）的原图，图库 1724 → 1635 张，节点与分类结构不变。
- 侧栏「国际版剪映」下载地址改为百度网盘。
- 关于页去掉「开发者其他应用」卡片，仅保留品牌卡、设置、说明与许可。

### V1.0.19

- 全量去作者信息：关于页、反馈页、侧栏文案中的「作者」表述改为中性词，源码注释同步清理。
- 构建默认走 R8 混淆：非组件类改名、包结构压平、去源码文件名与行号；`javac` 关闭调试信息。
- 签名切换为匿名证书（DN 不含姓名、单位、城市）。
- 新增 `tools/scan_apk_privacy.ps1`，可扫描 dex / 资源 / 清单 / 证书 / assets / so。

### V1.0.16

- 关于页移除打赏、收款二维码等入口，说明与许可改为仅供个人学习参考。
- 按新素材目录重建图库，补齐古装、甜妹可爱、文艺治愈等分类封面。

### V1.0.15

- 首页新增「快速分类 / 目录分类」双入口，两组独立排序、隐藏、恢复。
- 右下角新增侧边栏、收藏、最近浏览、设置快捷栏；设置项改为内联展示。
- 数据页新增全网使用人数、本人排名，反馈计入活跃分。

### V1.0.13

- 首个完整版本：浏览、收藏、镜像、学会、保存、分享、删除、搜索、随机、打卡、反馈和技巧教程。

## 反馈

- 应用内「反馈」入口可直接提交，自动携带版本号，审核后公开。
- GitHub Issue 可提交 BUG、分类建议、失效链接或使用建议。
