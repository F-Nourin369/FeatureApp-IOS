//
//  JSONHandler.swift
//  FeatureApp
//
//  Created by Fathima Nourin on 07/08/25.
//

import Foundation

class JSONHandler {
    static func load<T : Decodable>(_ filename: String) -> T {
        let data : Data
        
        guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
          fatalError("Couldn't load \(filename) from main bundle:\n")
        }
        do {
              data = try Data(contentsOf: url)
            
        } catch {
            fatalError("Couldn't load \(filename) from main bundle:\n")
        }
        do {
            let decoder = JSONDecoder()
            return try decoder.decode(T.self, from: data)
        }
        catch {
            fatalError("Couldn't load \(filename) from main bundle:\n")
        }
    }
}


