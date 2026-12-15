import Foundation

struct MakeupCombination: Identifiable, Codable, Equatable {
    let id: UUID
    let eye: String
    let blush: String
    let lip: String
    var isFavorite: Bool
    let skin: String
    let drawingImageName: String?

    init(
        id: UUID = UUID(),
        eye: String = "",
        blush: String = "",
        lip: String = "",
        isFavorite: Bool = false,
        skin: String = "Manequim01",
        drawingImageName: String? = nil
    ) {
        self.id = id
        self.eye = eye
        self.blush = blush
        self.lip = lip
        self.isFavorite = isFavorite
        self.skin = skin
        self.drawingImageName = drawingImageName
    }

    enum CodingKeys: String, CodingKey {
        case id, eye, blush, lip, isFavorite, skin, drawingImageName
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(UUID.self, forKey: .id)
        eye = try container.decode(String.self, forKey: .eye)
        blush = try container.decode(String.self, forKey: .blush)
        lip = try container.decode(String.self, forKey: .lip)
        isFavorite = try container.decodeIfPresent(Bool.self, forKey: .isFavorite) ?? false
        skin = try container.decodeIfPresent(String.self, forKey: .skin) ?? "Manequim01"
        drawingImageName = try container.decodeIfPresent(String.self, forKey: .drawingImageName)
    }
}
