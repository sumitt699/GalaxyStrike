# GalaxyStrike

A 2D space shooter built with C and Raylib.

## Build on macOS

Install dependencies:

```bash
brew install raylib cmake pkg-config
```

Build and run:

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release --parallel
./build/GalaxyStrike
```

## GitHub Actions

The workflow in `.github/workflows/build-macos.yml` builds an Intel macOS executable and uploads a ZIP artifact. Open the repository's **Actions** tab and select **Build GalaxyStrike (macOS)**, then choose **Run workflow**.

The executable artifact is retained for 14 days.
