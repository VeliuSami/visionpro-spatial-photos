import RealityKit
import UIKit

enum PhotoFrameFactory {
    static func makeFrameEntity(
        for photo: PhotoItem,
        position: SIMD3<Float>,
        index: Int
    ) async throws -> ModelEntity {
        let frameWidth: Float = 0.55
        let frameHeight: Float = 0.38
        let mesh = MeshResource.generatePlane(width: frameWidth, height: frameHeight)

        var material = PhysicallyBasedMaterial()
        if let cgImage = PhotoTextureFactory.makeCGImage(for: photo),
           let texture = try? await TextureResource.generate(from: cgImage, options: .init(semantic: .color)) {
            material.baseColor = .init(texture: .init(texture))
            material.roughness = .init(floatLiteral: 0.85)
            material.metallic = .init(floatLiteral: 0.05)
        } else {
            material.baseColor = .init(tint: .init(uiColor: UIColor(photo.accent)))
        }

        let photoEntity = ModelEntity(mesh: mesh, materials: [material])
        photoEntity.name = "photo-\(index)"
        photoEntity.position = position

        // Face the viewer at the origin.
        photoEntity.look(at: .zero, from: position, relativeTo: nil)

        let border = ModelEntity(
            mesh: .generateBox(width: frameWidth + 0.04, height: frameHeight + 0.04, depth: 0.008),
            materials: [SimpleMaterial(color: .white.withAlphaComponent(0.15), isMetallic: false)]
        )
        border.position.z = -0.005
        photoEntity.addChild(border)

        photoEntity.components.set(InputTargetComponent())
        photoEntity.generateCollisionShapes(recursive: true)

        return photoEntity
    }
}
