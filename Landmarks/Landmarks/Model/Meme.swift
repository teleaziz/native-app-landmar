/*
Meme model for displaying memes from Imgflip API.
*/

import Foundation
import SwiftUI

/// A structure that defines the properties of a meme.
struct Meme: Hashable, Identifiable, Codable {
    var id: String
    var name: String
    var url: String
    var width: Int
    var height: Int
    var boxCount: Int
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case url
        case width
        case height
        case boxCount = "box_count"
    }
    
    static func == (lhs: Meme, rhs: Meme) -> Bool {
        return lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

/// Response structure for Imgflip API
struct ImgflipResponse: Codable {
    var success: Bool
    var data: ImgflipData
}

struct ImgflipData: Codable {
    var memes: [Meme]
}
