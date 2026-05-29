//
//  ContentView.swift
//  GreetingsApp
//
//  Created by MacBook Pro on 23/04/2026.
//

import SwiftUI
import TipKit

struct ContentView: View {
    

    @AppStorage("language") var language: String = "en"
    @AppStorage("layoutDirectionString") var layoutDirectionString: String = LEFT_TO_RIGHT
    
    var layoutDirection: LayoutDirection {
        layoutDirectionString == LEFT_TO_RIGHT ? .leftToRight : .rightToLeft
    }
    
    var body: some View {
        MainView(language: $language ,
                 layoutDirectionString: $layoutDirectionString)
        .environment(\.locale, Locale(identifier:language))
        .environment(\.layoutDirection, layoutDirection)
        .task{
            try? Tips.resetDatastore()
            try? Tips.configure([
                .displayFrequency(.immediate),
                .datastoreLocation(.applicationDefault)
            ])
        }
    }
}

#Preview {
    ContentView()
}
