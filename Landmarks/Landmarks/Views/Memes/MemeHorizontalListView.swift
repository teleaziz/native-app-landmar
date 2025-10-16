/*
A view that scrolls a list of memes horizontally.
*/

import SwiftUI

/// A view that scrolls a list of memes horizontally.
struct MemeHorizontalListView: View {
    let memeList: [Meme]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(spacing: Constants.standardPadding) {
                Spacer()
                    .frame(width: Constants.standardPadding)
                ForEach(memeList) { meme in
                    MemeListItemView(meme: meme)
                        .aspectRatio(Constants.landmarkListItemAspectRatio, contentMode: .fill)
                }
            }
        }
    }
}

#Preview {
    let sampleMemes = [
        Meme(id: "181913649", name: "Drake Hotline Bling", url: "https://i.imgflip.com/30b1gx.jpg", width: 1200, height: 1200, boxCount: 2),
        Meme(id: "87743020", name: "Two Buttons", url: "https://i.imgflip.com/1g8my4.jpg", width: 600, height: 908, boxCount: 3)
    ]

    MemeHorizontalListView(memeList: sampleMemes)
        .frame(height: 180.0)
}
