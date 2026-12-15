import SwiftUI
import UIKit

struct SavedDrawingManequim: View {
    let drawingImage: UIImage

    var body: some View {
        Image(uiImage: drawingImage)
            .resizable()
            .scaledToFit()
            .frame(maxWidth: 750)
            .scaleEffect(1.2)
            .offset(y: 50)

            //.clipped()
    }
}


