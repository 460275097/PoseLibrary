# -*- coding: utf-8 -*-
r"""剔除带厂商 ICC 版权串的图片（Copyright 标签）

- 扫描 assets/lib 下 JPG 头部 128KB，命中 b"Copyright" 即视为带厂商 ICC 版权描述
- 从 assets/library.json 中删除对应条目，自底向上重算 direct / count / cover
- 删除空节点、清理父节点 children、清理 home / catalog / random 引用
- 删除 assets/lib 中的原图
- 导出 tools/exclude_images.json（"节点路径/源文件名"），build_assets.py 会读它，
  以后重新建库也不会再把这几张图带回来
"""
import json
import os
import shutil

APP = r"C:\PoseLibDev\PoseLibApp"
ASSETS = os.path.join(APP, "assets")
LIB_DIR = os.path.join(ASSETS, "lib")
LIB_JSON = os.path.join(ASSETS, "library.json")
EXCLUDE_OUT = r"C:\PoseLibDev\tools\exclude_images.json"
HEAD = 131072


def find_bad():
    bad = []
    for f in sorted(os.listdir(LIB_DIR)):
        p = os.path.join(LIB_DIR, f)
        if not os.path.isfile(p):
            continue
        with open(p, "rb") as fh:
            head = fh.read(HEAD)
        if b"Copyright" in head:
            bad.append("lib/" + f)
    return bad


def main():
    lib = json.load(open(LIB_JSON, encoding="utf-8"))
    bad = set(find_bad())
    print("命中 Copyright 的图：%d 张" % len(bad))

    # 记录被剔除图片的（节点路径, 源文件名），供重建时排除
    excluded = []
    for path, node in lib["nodes"].items():
        for rel_lib, name in node["images"]:
            if rel_lib in bad:
                excluded.append((path + "/" if path else "") + name)

    for node in lib["nodes"].values():
        node["images"] = [im for im in node["images"] if im[0] not in bad]

    # 自底向上重算
    ranked = sorted(lib["nodes"].items(), key=lambda kv: -kv[1]["depth"])
    removed = []
    for path, node in ranked:
        node["direct"] = len(node["images"])
        node["count"] = node["direct"] + sum(
            lib["nodes"][c]["count"] for c in node["children"] if c in lib["nodes"])
        if node["images"]:
            node["cover"] = node["images"][0][0]
        else:
            node.pop("cover", None)
            for c in node["children"]:
                if c in lib["nodes"] and lib["nodes"][c].get("cover"):
                    node["cover"] = lib["nodes"][c]["cover"]
                    break
        if node["count"] <= 0:
            removed.append(path)

    for path in removed:
        lib["nodes"].pop(path, None)
    for node in lib["nodes"].values():
        node["children"] = [c for c in node["children"] if c in lib["nodes"]]
        node["count"] = node["direct"] + sum(lib["nodes"][c]["count"] for c in node["children"])

    lib["root"] = [r for r in lib["root"] if r in lib["nodes"] and lib["nodes"][r]["count"] > 0]
    lib["home"] = [h for h in lib["home"] if h.get("node") in lib["nodes"]]
    lib["catalog"] = [c for c in lib["catalog"] if c.get("node") in lib["nodes"]]
    lib["random"] = [r for r in lib["random"] if r in lib["nodes"]]
    lib["total"] = sum(lib["nodes"][r]["count"] for r in lib["root"])
    lib["generated"] = lib["generated"]

    json.dump(lib, open(LIB_JSON, "w", encoding="utf-8"),
              ensure_ascii=False, separators=(",", ":"))
    json.dump(sorted(excluded), open(EXCLUDE_OUT, "w", encoding="utf-8"),
              ensure_ascii=False, indent=1)

    # 不直接删：移到备份目录，方便反悔
    backup = r"C:\PoseLibDev\backup\icc_removed"
    os.makedirs(backup, exist_ok=True)
    for rel in sorted(bad):
        src = os.path.join(ASSETS, rel.replace("/", os.sep))
        shutil.move(src, os.path.join(backup, os.path.basename(src)))

    print("删除节点：%s" % (removed if removed else "无"))
    print("总图：%d，节点：%d，一级分类：%d，首页卡：%d，目录卡：%d"
          % (lib["total"], len(lib["nodes"]), len(lib["root"]),
             len(lib["home"]), len(lib["catalog"])))
    print("排除清单：%s（%d 条）" % (EXCLUDE_OUT, len(excluded)))


main()
