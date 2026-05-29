//
//  VerticalTitleView.swift
//  GreetingsApp
//
//  Created by MacBook Pro on 27/05/2026.
//

import SwiftUI

struct VerticalTitleView: View {
    var body: some View {
        
        VStack(alignment: .leading) {
            
            GreetingsTextView()
            
            RotateableCircleView()
            
            Spacer()

        }.padding(10)
    }
}

#Preview {
    VerticalTitleView()
}
