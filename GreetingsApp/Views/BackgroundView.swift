//
//  BackgroundView.swift
//  GreetingsApp
//
//  Created by MacBook Pro on 23/04/2026.
//

import SwiftUI

struct BackgroundView: View {
    var body: some View {
        LinearGradient(colors: [.myBlue1, .myBlue2], startPoint: .topLeading, endPoint: .topTrailing)
            .opacity(0.3)
            .ignoresSafeArea()
    }
}

#Preview {
    BackgroundView()
}
