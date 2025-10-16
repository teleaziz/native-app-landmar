/*
A view that shows a single meme in a list.
*/

import SwiftUI

/// A view that shows a single meme in a list.
struct MemeListItemView: View {
    let meme: Meme

    var body: some View {
        AsyncImage(url: URL(string: meme.url)) { phase in
            switch phase {
            case .empty:
                ProgressView()
            case .success(let image):
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            case .failure:
                Image(systemName: "photo")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .foregroundColor(.gray)
            @unknown default:
                EmptyView()
            }
        }
        .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
        .overlay {
            ReadabilityRoundedRectangle()
        }
        .clipped()
        .cornerRadius(Constants.cornerRadius)
        .overlay(alignment: .bottom) {
            Text(meme.name)
                .font(.title3).fontWeight(.semibold)
                .multilineTextAlignment(.center)
                .foregroundColor(.white)
                .padding(.bottom)
        }
    }
}

#Preview {
    let sampleMeme = Meme(
        id: "181913649",
        name: "Drake Hotline Bling",
        url: "https://i.imgflip.com/30b1gx.jpg",
        width: 1200,
        height: 1200,
        boxCount: 2
    )
    
    MemeListItemView(meme: sampleMeme)
        .frame(width: 252.0, height: 180.0)
}
