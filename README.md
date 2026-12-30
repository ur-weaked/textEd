<p align="center">
  <img src="fastlane/metadata/android/en-US/images/icon.png" width="112" alt="textEd icon" />
</p>

<h1 align="center">textEd</h1>

<p align="center">
  A clean, lightweight, completely offline text editor for Android.
</p>

---

## Why textEd

**textEd** opens straight into a blank page so you can start writing right away. It is built for quick notes, logs, configuration files, and very large documents—without ads, accounts, or background activity.

## What it does

- **Comfortable with large files** — keeps scrolling responsive and asks before opening files over 200 MB so you can choose safe read-only viewing.
- **Safety backups (`~`)** — saves a copy of the previous version right next to your file on every save (optional).
- **Everyday editing tools** — Undo and Redo, Tab button above the keyboard, word wrap toggle, and docked, floating, or hidden toolbar layouts.
- **Optional clipboard panel** — stays off until you turn it on. Keeps up to 25 recent items (up to 64 KB each); only pinned items remain saved after closing the app.
- **Easy on the eyes** — follows your phone's colors on newer Android devices, with **Forest Sage** as the default fallback, plus Light, Dark, optional **Pure black**, Paper, Sepia, and Slate palettes.
- **Character codes & line breaks** — reads and converts common text formats (UTF-8, UTF-16, Windows-1252, ISO-8859-1) and line breaks (LF, CRLF, CR).

## Privacy

**textEd has no internet permission.** Everything you open, type, pin, or save stays on your device. See [PRIVACY.md](PRIVACY.md) for details.

## Download

- **F-Droid** — *Coming soon* (this repository is structured for F-Droid listing)
- **GitHub Releases** — Check the Releases tab once the first tagged build is published

## Versions

textEd uses simple date-based versions (`yy.mm.dd` with an optional letter for same-day fixes). See [CHANGELOG.md](CHANGELOG.md) for what changed at a glance.

---

<details>
<summary>Building from source</summary>

1. Open this folder in Android Studio, or push it to GitHub to build with the included GitHub Actions workflow.
2. Run tests and assemble:
   - `gradle testDebugUnitTest`
   - `gradle assembleRelease`
3. F-Droid submission metadata template lives in `fdroid/wkd.texted.app.yml`. Replace `<your-username>` with your GitHub username and add phone screenshots under `fastlane/metadata/android/en-US/images/phoneScreenshots/` before submitting.

</details>

## License

Licensed under the [Apache License 2.0](LICENSE).
