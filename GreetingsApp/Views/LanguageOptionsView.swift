//
//  LanguageOptionsView.swift
//  GreetingsApp
//
//  Created by MacBook Pro on 28/05/2026.
//

import SwiftUI

struct LanguageOptionsView: View {
    
    @Binding var language: String
    @Binding var layoutDirectionString: String
    
    var body: some View {
        
        Menu {
            Button("English"){
                language = "en"
                layoutDirectionString = LEFT_TO_RIGHT
            }
            Button("Urdu"){
                language = "ur"
                layoutDirectionString = RIGHT_TO_LEFT
            }
        } label: {
            Image(systemName: "gearshape.fill")
                .foregroundStyle(.black)
        }
    }
}

#Preview {
    LanguageOptionsView(language: .constant("en"), layoutDirectionString: .constant(LEFT_TO_RIGHT))
}
