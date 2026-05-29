//
//  TitleView.swift
//  GreetingsApp
//
//  Created by MacBook Pro on 23/04/2026.
//

import SwiftUI

struct TitleView: View {
    
    var body: some View {
        
        
        HStack {
            
            GreetingsTextView()
            
            Spacer()
            
            RotateableCircleView()

        }
    }
}

#Preview {
    TitleView()
        .padding()
    
    Spacer()
}
