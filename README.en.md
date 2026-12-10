<p align="center">
  <img src="docs/icon.png" width="132" alt="PoseLib">
</p>

<h1 align="center">PoseLib (美拍姿势库)</h1>

<p align="center"><b>No more awkward posing — capture every good moment.</b></p>

<p align="center">
  <a href="README.md">中文</a> | English
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Android-5.0%2B-3DDC84?logo=android&logoColor=white" alt="Android 5.0+">
  <img src="https://img.shields.io/badge/Java-8-orange" alt="Java 8">
  <img src="https://img.shields.io/badge/version-1.0.20-blue" alt="version 1.0.20">
  <img src="https://img.shields.io/badge/license-personal%20study%20only-lightgrey" alt="personal study only">
</p>

---

## What it is

**PoseLib** is an offline Android reference app for photo posing. It is built for people who freeze up in front of a camera: pick a reference photo, copy the body position, hand placement, camera height and subject-to-frame ratio, then shoot.

Android only. No iOS project, no IPA.

- Version: **V1.0.20** (versionCode `1020`)
- Package: `com.poselib.app`
- Built-in gallery: **1635** original photos, **23** top-level categories, 25 category covers, 8 tip illustrations
- APK size: about **289 MB** (all images bundled, so it is large)
- Minimum: Android 5.0 (API 21), portrait only

## Screenshots

<table>
  <tr>
    <td align="center" width="33%"><img src="docs/screenshots/home.jpg" width="240" alt="Home"><br><sub>Home: quick entries, quick / catalog categories, 3-column covers</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/grid.jpg" width="240" alt="Grid"><br><sub>Category grid: 2 per row, tap for the original photo and shooting tip</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/sidebar.jpg" width="240" alt="Sidebar"><br><sub>Sidebar: favorites, recent, check-in, learned, tips and full catalog</sub></td>
  </tr>
  <tr>
    <td align="center" width="33%"><img src="docs/screenshots/categories.jpg" width="240" alt="Catalog"><br><sub>Catalog: 23 top-level categories, expandable with photo counts</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/tips.jpg" width="240" alt="Shooting tips"><br><sub>Shooting tips: 8 illustrated topics, phone portrait and AI retouch workflow</sub></td>
    <td align="center" width="33%"></td>
  </tr>
</table>

## Download

- Baidu Netdisk: [PoseLib](https://pan.baidu.com/s/5gZ0hq4QQPHVSmFj_XYwnnA)

## Features

- Two entry groups on the home screen: quick categories and catalog categories, each with independent ordering and hiding.
- Grid columns switchable between 2 / 3 / 4 / 5 / 6; images are decoded at sample size in grids and at full quality in the viewer.
- Viewer: swipe, pinch zoom, double tap, mirror, favorite, learned, save, share, delete.
- Lists for favorites, recent (max 20) and learned; daily check-in with streak.
- Stats page: photos viewed, favorites, most viewed category, zoom count, total time, longest session, learned count.
- Random pick limited to six categories; search by category or image title; 8 illustrated shooting-tip topics.
- Settings: text size, dark mode, default mirror, grid columns, one-tap reset.
- Anonymous open counter and rough user ranking, local random ID only.

## Build

Requirements: Windows 10/11 + PowerShell 7, JDK 17, Android build-tools (`aapt2`, `d8` with R8, `zipalign`, `apksigner`), `android.jar`, Python 3 + Pillow.

```powershell
python tools\build_assets.py      # rebuild gallery index and covers
powershell -ExecutionPolicy Bypass -File build.ps1
```

`build.ps1` bumps the version, writes the manifest, compiles resources and Java, runs R8 obfuscation, fixes asset path separators and signs the APK. Use `-NoObfuscate` to fall back to d8 without obfuscation. An equivalent `build.gradle` is included for Gradle users.

## Copyright

**For personal study and photo reference only. Commercial use is prohibited.**

- The app and its code are for personal, non-commercial use. Do not repackage for sale, publish to app stores for profit, or distribute commercially.
- Pose photos belong to their original authors. This project claims no copyright over them. If a rights holder believes content infringes their rights, open an issue or use the in-app Feedback with the image ID and it will be removed after verification.
- Signing keys and `keystore.properties` are never committed.

## Changelog

- **V1.0.20** — removed 89 photos carrying vendor ICC copyright strings (1724 → 1635); updated the CapCut international download link; dropped the "other apps" card from the About page.
- **V1.0.19** — removed all author wording and contact info; R8 obfuscation on by default; anonymous signing certificate; added an APK privacy scanner.
- **V1.0.16** — removed donation entries; rebuilt the gallery with new categories.
- **V1.0.15** — dual category entries, floating quick bar, inline settings, ranking stats.
- **V1.0.13** — first complete release.
