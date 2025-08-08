//
//  MainViewModel.swift
//  FeatureApp
//
//  Created by Fathima Nourin on 07/08/25.
//

import Foundation

class MainViewModel : ObservableObject, Equatable, Hashable {
    
    @Published var landscapes : [Landscape] = JSONHandler.load("landsape")
    
    
    ///To make  the view model Equatable
    static func == (lhs: MainViewModel, rhs: MainViewModel) -> Bool {
       return lhs.id == rhs.id
    }
    
    ///To make the view model Identifiable
    var id = UUID()
    
    ///To make the view model hashable
    func hash(into hasher: inout Hasher) {
        id.hash(into: &hasher)
    }
    
    ///Dictionary that can store the data of landscapes based on the different category
    var categories : [String : [Landscape]] {
        Dictionary(grouping: landscapes, by : {$0.type.rawValue})
    }
}
