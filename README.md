# Selah Browser

[![Linux build](https://img.shields.io/github/check-runs/iosif-dan/Selah-Browser/main?nameFilter=Desktop%20build%20%28ubuntu-24.04%29&label=Linux)](https://github.com/iosif-dan/Selah-Browser/actions/workflows/build.yml)
[![Windows build](https://img.shields.io/github/check-runs/iosif-dan/Selah-Browser/main?nameFilter=Desktop%20build%20%28windows-2022%29&label=Windows)](https://github.com/iosif-dan/Selah-Browser/actions/workflows/build.yml)
[![Android build](https://img.shields.io/badge/Android-N%2FA-lightgrey?logo=android)](https://github.com/iosif-dan/Selah-Browser/issues)

## Development setup

### Enable automatic C++ formatting

Selah uses `clang-format` and the repository's `.clang-format` configuration to keep C++ formatting consistent.

1. Install `clang-format` and make sure it is available on your `PATH`.
2. From the repository root, run:

   ```bash
   bash scripts/install-git-hooks.sh
   ```

The Git pre-commit hook automatically formats staged C/C++ source files and re-stages them before the commit. It skips common dependency and generated-code directories (`third_party/`, `external/`, `vendor/`, `build/`, and `importedcontent/`).

To run the formatter manually on a file:

```bash
clang-format -i path/to/file.cpp
```

Git hooks are local to each clone, so run the installer once after cloning the repository. GitHub Actions independently checks all tracked C/C++ source files to ensure formatting rules are followed.

---

<p align="center">
  <sub>Built with C++23 and Qt 6.10 · <a href="https://github.com/iosif-dan/Selah-Browser/actions">GitHub Actions</a></sub>
</p>
