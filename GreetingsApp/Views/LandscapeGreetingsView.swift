//
//  LandscapeGreetingsView.swift
//  GreetingsApp
//
//  Created by MacBook Pro on 27/05/2026.
//

import SwiftUI

struct LandscapeGreetingsView: View {
    var body: some View {
      
        ZStack {
            
            BackgroundView()
            
            HStack {
            
                // Greetings title
                VerticalTitleView()
                
                Spacer()
                
                // Texts
                MessagesView()
                
                
            }
            .padding()
        }
    }
}

#Preview {
    LandscapeGreetingsView()
}
