//
//  MainView.swift
//  GreetingsApp
//
//  Created by MacBook Pro on 27/05/2026.
//

import SwiftUI

//iPhone Potrait = Compact width, Regular Height (Human Interface Guildelines)
//iPad = Regualr width, Regular Height (Human Interface Guildelines)

struct MainView: View {
    
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @Environment(\.verticalSizeClass) var verticalSizeClass
    
    var isIPhonePotrait: Bool {
        horizontalSizeClass == .compact && verticalSizeClass == .regular
    }
    
    var isIPad: Bool {
        horizontalSizeClass == .regular && verticalSizeClass == .regular
    }
    
    @Binding var language: String
    @Binding var layoutDirectionString: String
    
    
    var body: some View {
        if(isIPhonePotrait || isIPad){
            NavigationStack {
                GreetingsView()
                    .toolbar{
                        ToolbarItem(placement: .topBarTrailing){
                            LanguageOptionsView(language: $language, layoutDirectionString: $layoutDirectionString)
                        }
                    }
            }
        }
        else{
            NavigationStack {
                LandscapeGreetingsView()
                    .toolbar{
                        ToolbarItem(placement: .topBarTrailing){
                            LanguageOptionsView(language: $language, layoutDirectionString: $layoutDirectionString)
                        }
                    }
            }
        }
            
    }
}

#Preview {
    MainView(language: .constant("en"), layoutDirectionString: .constant(LEFT_TO_RIGHT))
}
