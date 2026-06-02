import SwiftUI

struct PhotoItem: Identifiable, Hashable {
    let id: UUID
    let title: String
    let subtitle: String
    let accent: Color

    init(id: UUID = UUID(), title: String, subtitle: String, accent: Color) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.accent = accent
    }
}

extension PhotoItem {
    static let samples: [PhotoItem] = [
        PhotoItem(title: "Coastline", subtitle: "Golden hour", accent: .orange),
        PhotoItem(title: "Forest Path", subtitle: "Morning mist", accent: .green),
        PhotoItem(title: "City Lights", subtitle: "Blue hour", accent: .cyan),
        PhotoItem(title: "Mountain Lake", subtitle: "Alpine stillness", accent: .blue),
        PhotoItem(title: "Desert Dunes", subtitle: "Warm wind", accent: .yellow)
    ]
}
