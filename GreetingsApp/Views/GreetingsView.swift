//
//  GreetingsView.swift
//  GreetingsApp
//
//  Created by MacBook Pro on 27/05/2026.
//

import SwiftUI

struct GreetingsView: View {
    var body: some View {
        
        ZStack {
            
            BackgroundView()
            
            VStack(alignment: .leading, spacing: 20) {
                
                // Greetings title
                TitleView()
                
                Spacer()
                
                // Texts
                MessagesView()
                
                Spacer()
                
            }
            .padding()
        }
    }
}

#Preview {
    GreetingsView()
}
