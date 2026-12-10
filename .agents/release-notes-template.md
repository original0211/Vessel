# Release notes template

Copy this skeleton for every GitHub Release. Fill every field; write "none"
or "not run" rather than deleting a line — a missing line reads as an
oversight, an explicit "not run" is a statement. Established 2026-12-11
(EMBER-A3, design review item D7-1).

---

## Vessel vX.Y.Z

### Versions

- App: vX.Y.Z (build NNNN; Android versionCodes 3NNN/4NNN/6NNN)
- mihomo core: vA.B.C (submodule pin `hhhhhhhh`)
- sing-box core: vA.B.C (pinned asset digests)

### What changed

<!-- Generated changelog entries, then hand-written notes for anything the
     generator cannot see (design batches, behaviour changes). -->

### Downloads and verification

- Android: `Vessel-vX.Y.Z-android-{armeabi-v7a,arm64-v8a,x86_64}.apk`
- Windows: `Vessel-vX.Y.Z-windows-{amd64,arm64}-{setup.exe,zip}`
- `SHA256SUMS` covers every asset above; verify before installing:
  `sha256sum -c SHA256SUMS` (or compare the digest by hand).

### Rollback

Previous release: https://github.com/original0211/Vessel/releases/tag/vP.Q.R
Installing it over this version keeps local configuration (same signing key
on Android; same install directory on Windows).

### Known issues

1. <!-- top issue, with workaround if one exists -->
2. <!-- second -->
3. <!-- third; write "none known" if the list is empty -->

### Device checklist result

<!-- Per item: passed / failed / not run. Surfaces are claimed only at the
     level in .agents/evidence-levels.md. -->

- Windows: …
- Android: …
