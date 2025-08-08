//
//  Landmark.swift
//  FeatureApp
//
//  Created by Fathima Nourin on 07/08/25.
//

import Foundation

struct Landscape : Identifiable , Decodable , Equatable , Hashable {
    
    static func == (lhs: Landscape, rhs: Landscape) -> Bool {
         return lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    var id = UUID()
    var name : String
    var type : Category
    var imageUrl : String
    var location : LocationModel
    var description : String
    var rating : Int
    var isFavorite : Bool
    
    enum Category : String , Decodable , CaseIterable {
    case Land = "Land"
    case River = "River"
    case Mountain = "Mountain"
    }
    
}
