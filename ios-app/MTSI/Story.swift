//
//  Story.swift
//  MTSI
//
//  Created by Frank Yang on 7/21/24.
//

import Foundation

class Story: Identifiable, ObservableObject, CustomStringConvertible, Decodable {
    @Published public var purchased: Bool
    
    var id: UUID
    var name: String
    var desc: String
    var content: String
    var starRequirement: Int
    var cover: String
    
    init(id: UUID = UUID(), name: String, desc: String, content: String, purchased: Bool, cover: String?, starRequirement: Int = 3) {
        self.id = id
        self.name = name
        self.desc = desc
        self.content = content
        self.cover = cover ?? name.components(separatedBy: " ").last ?? ""
        self.starRequirement = starRequirement
        self.purchased = purchased
    }
    
    var description: String {
        return self.desc
    }
    
    func purchaseStory() {
        self.purchased = true
    }
    
    private enum CodingKeys: String, CodingKey {
        case id, name, desc, content, starRequirement, purchased
    }
    
    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if let idString = try container.decodeIfPresent(String.self, forKey: .id) {
            self.id = UUID(uuidString: idString) ?? UUID()
        } else {
            self.id = UUID()
        }
        self.name = try container.decode(String.self, forKey: .name)
        self.desc = try container.decode(String.self, forKey: .desc)
        self.content = try container.decode(String.self, forKey: .content)
        self.starRequirement = try container.decodeIfPresent(Int.self, forKey: .starRequirement) ?? 3
        self.purchased = try container.decodeIfPresent(Bool.self, forKey: .purchased) ?? false
        self.cover = name.components(separatedBy: " ").last ?? ""
    }
}
