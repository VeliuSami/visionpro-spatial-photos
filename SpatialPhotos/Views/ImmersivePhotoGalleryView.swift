import ARKit
import RealityKit
import SwiftUI

struct ImmersivePhotoGalleryView: View {
    @Environment(PhotoGalleryModel.self) private var model
    @State private var session = ARKitSession()

    var body: some View {
        RealityView { content in
            let root = Entity()
            root.name = "gallery-root"
            content.add(root)

            await configureWorldTrackingIfAvailable()

            let positions = SpatialPhotoLayout.positions(count: model.photos.count)
            for (index, photo) in model.photos.enumerated() {
                guard index < positions.count else { continue }
                if let frame = try? await PhotoFrameFactory.makeFrameEntity(
                    for: photo,
                    position: positions[index],
                    index: index
                ) {
                    root.addChild(frame)
                }
            }

            if #available(visionOS 26.0, *) {
                await addSpatialPresentationSample(to: root)
            }
        }
        .gesture(SpatialTapGesture().targetedToAnyEntity().onEnded { value in
            let name = value.entity.name
            if name.hasPrefix("photo-"),
               let index = Int(name.replacingOccurrences(of: "photo-", with: "")),
               index < model.photos.count {
                model.select(model.photos[index])
            }
        })
    }

    private func configureWorldTrackingIfAvailable() async {
        guard WorldTrackingProvider.isSupported else { return }
        let provider = WorldTrackingProvider()
        do {
            try await session.run([provider])
        } catch {
            // Immersive gallery still works with static placement.
        }
    }

    @available(visionOS 26.0, *)
    private func addSpatialPresentationSample(to root: Entity) async {
        guard let cgImage = PhotoTextureFactory.makeCGImage(for: model.photos[0]),
              let url = PhotoTextureFactory.writeTemporaryJPEG(cgImage) else { return }
        defer { try? FileManager.default.removeItem(at: url) }

        do {
            let spatialImage = try await ImagePresentationComponent.Spatial3DImage(contentsOf: url)
            try await spatialImage.generate()
            var component = ImagePresentationComponent(spatial3DImage: spatialImage)
            component.desiredViewingMode = .spatial3D

            let entity = Entity()
            entity.name = "spatial-sample"
            entity.position = [0, 1.85, -0.9]
            entity.scale = [0.35, 0.35, 0.35]
            entity.components.set(component)
            root.addChild(entity)
        } catch {
            // Spatial generation is optional; framed gallery remains the primary experience.
        }
    }
}

#Preview(immersionStyle: .full) {
    ImmersivePhotoGalleryView()
        .environment(PhotoGalleryModel())
}
