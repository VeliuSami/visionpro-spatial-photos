import SwiftUI

struct ContentView: View {
    @Environment(PhotoGalleryModel.self) private var model
    @Environment(\.openImmersiveSpace) private var openImmersiveSpace
    @Environment(\.dismissImmersiveSpace) private var dismissImmersiveSpace

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 24) {
                header

                ScrollView {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 180), spacing: 16)], spacing: 16) {
                        ForEach(model.photos) { photo in
                            PhotoCard(photo: photo, isSelected: model.selectedPhotoID == photo.id)
                                .onTapGesture { model.select(photo) }
                        }
                    }
                }

                immersiveButton
            }
            .padding(32)
            .navigationTitle("Spatial Photos")
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Vision Pro Gallery")
                .font(.largeTitle.bold())
            Text("Browse memories in a window, then step into an immersive arc of photos anchored in your space.")
                .font(.title3)
                .foregroundStyle(.secondary)
        }
    }

    private var immersiveButton: some View {
        Button {
            Task {
                if model.immersiveSpaceIsOpen {
                    await dismissImmersiveSpace()
                    model.immersiveSpaceIsOpen = false
                } else {
                    switch await openImmersiveSpace(id: "PhotoGallery") {
                    case .opened:
                        model.immersiveSpaceIsOpen = true
                    default:
                        break
                    }
                }
            }
        } label: {
            Label(
                model.immersiveSpaceIsOpen ? "Leave Immersive Gallery" : "Enter Immersive Gallery",
                systemImage: model.immersiveSpaceIsOpen ? "xmark.circle" : "visionpro"
            )
            .font(.title2)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.borderedProminent)
    }
}

private struct PhotoCard: View {
    let photo: PhotoItem
    let isSelected: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [photo.accent, photo.accent.opacity(0.45)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(height: 120)
                .overlay {
                    Text(photo.title)
                        .font(.headline)
                        .foregroundStyle(.white)
                }

            Text(photo.subtitle)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(12)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .strokeBorder(isSelected ? photo.accent : .clear, lineWidth: 3)
        }
    }
}

#Preview(windowStyle: .automatic) {
    ContentView()
        .environment(PhotoGalleryModel())
}
