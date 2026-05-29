//
//  GreetingsTextView.swift
//  GreetingsApp
//
//  Created by MacBook Pro on 27/05/2026.
//

import SwiftUI

struct GreetingsTextView: View {
    var body: some View {
        VStack(alignment: .leading,){
            Text("Greetings!")
                .font(.largeTitle)
                .fontWeight(.semibold)
            Text("Welcome to my first SwiftUI iOS App")
                .font(.headline)
                .fontWeight(.thin)
        }
    }
}

#Preview {
    GreetingsTextView()
}
