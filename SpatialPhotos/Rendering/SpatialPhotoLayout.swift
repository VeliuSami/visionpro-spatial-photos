import simd

enum SpatialPhotoLayout {
    /// Arranges frames on an arc using the C++ layout helper.
    static func positions(count: Int, radius: Float = 1.35, height: Float = 1.45) -> [SIMD3<Float>] {
        guard count > 0 else { return [] }

        let spread: Float = 0.9
        let start = -spread / 2
        let step = count > 1 ? spread / Float(count - 1) : 0

        return (0..<count).map { index in
            let angle = start + step * Float(index)
            let vec = sp_arc_position(radius, angle, height)
            return SIMD3<Float>(vec.x, vec.y, vec.z)
        }
    }
}
