# Contributing

Thanks for helping make **textEd** better!

## Ways to help
- **Report a problem** — open an issue describing what happened and which Android version you use.
- **Suggest an idea** — keep suggestions focused on fast, simple, offline text editing.
- **Translations** — additional languages can be added under `app/src/main/res/values-<lang>/` and `fastlane/metadata/android/<lang>/`.

## Release notes style
Keep Fastlane changelogs (`fastlane/metadata/android/en-US/changelogs/<versionCode>.txt`) short, plain, and easy to scan—focus on what changed for the person using the app.

## Preparing an F-Droid update
1. Update `versionCode` and `versionName` (`yy.mm.ddn`) in `app/build.gradle.kts`.
2. Add a matching `fastlane/metadata/android/en-US/changelogs/<versionCode>.txt` file.
3. Update `CHANGELOG.md` with the same quick summary.
4. Tag the release as `v<versionName>` (for example, `v26.12.29`).

Every pull request runs automated tests and builds automatically via GitHub Actions.
