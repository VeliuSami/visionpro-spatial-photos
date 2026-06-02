import Observation
import SwiftUI

@Observable
final class PhotoGalleryModel {
    var photos: [PhotoItem] = PhotoItem.samples
    var selectedPhotoID: PhotoItem.ID?
    var immersiveSpaceIsOpen = false

    var selectedPhoto: PhotoItem? {
        guard let selectedPhotoID else { return nil }
        return photos.first { $0.id == selectedPhotoID }
    }

    func select(_ photo: PhotoItem) {
        selectedPhotoID = photo.id
    }
}
