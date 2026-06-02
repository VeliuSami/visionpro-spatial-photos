# Vision Pro Spatial Photos Experience

A basic **Apple Vision Pro** photo gallery built with **Swift**, **SwiftUI**, **RealityKit**, **ARKit**, **Metal**, and **C++** layout math. Browse sample memories in a window, then open an immersive space where photos are arranged on an arc around you.

**Repository:** [github.com/VeliuSami/visionpro-spatial-photos](https://github.com/VeliuSami/visionpro-spatial-photos)

## Features

- **SwiftUI** window with a selectable photo grid
- **ImmersiveSpace** gallery using **RealityKit** `RealityView` and textured frame entities
- **ARKit** `WorldTrackingProvider` session for spatial anchoring when supported
- **C++** arc layout (`Transform3D.cpp`) bridged into Swift for frame positions
- **Metal** vignette shader (`PhotoFrame.metal`) included in the target
- **visionOS 26+** optional `ImagePresentationComponent` spatial sample (device recommended)

## Requirements

- Xcode 16+ (tested with Xcode 26.x)
- visionOS 2.0+ SDK (simulator or Apple Vision Pro)
- Apple Vision Pro hardware for full spatial photo generation

## Getting started

1. Clone the repo:
   ```bash
   git clone https://github.com/VeliuSami/visionpro-spatial-photos.git
   cd visionpro-spatial-photos
   ```
2. Open `SpatialPhotos.xcodeproj` in Xcode.
3. Select the **SpatialPhotos** scheme and a **visionOS Simulator** or your device.
4. Run (⌘R), pick photos in the window, then tap **Enter Immersive Gallery**.

## Project structure

```
SpatialPhotos/
├── SpatialPhotosApp.swift      # App entry + ImmersiveSpace
├── Views/                      # SwiftUI UI + RealityView immersive scene
├── Models/                     # Gallery state
├── Rendering/                  # Textures, frames, layout
├── Math/Transform3D.cpp        # 3D arc positioning (C++)
├── Shaders/PhotoFrame.metal    # Frame vignette Metal shader
└── Assets.xcassets
```

## Notes

This is intentionally **small and educational**—sample images are procedurally generated gradients, not a full Photos library integration. Extend by loading `UIImage`/`PhotosPicker` assets, wiring the Metal shader into custom materials, or expanding ARKit anchoring to specific surfaces.

## License

MIT — use freely for learning and portfolio demos.
