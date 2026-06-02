import SwiftUI

@main
struct SpatialPhotosApp: App {
    @State private var galleryModel = PhotoGalleryModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(galleryModel)
        }
        .defaultSize(width: 900, height: 700)

        ImmersiveSpace(id: "PhotoGallery") {
            ImmersivePhotoGalleryView()
                .environment(galleryModel)
        }
        .immersionStyle(selection: .constant(.mixed), in: .mixed, .full)
    }
}
