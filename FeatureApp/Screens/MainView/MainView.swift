//
//  MainView.swift
//  FeatureApp
//
//  Created by Fathima Nourin on 07/08/25.
//

import SwiftUI

struct MainView: View {
    var body: some View {
        NavigationSplitView {
            List {
                
            }
        } detail: {
            Text("Detail")
        }
    }
}

#Preview {
    MainView()
}
