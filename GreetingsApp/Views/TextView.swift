//
//  TextView.swift
//  GreetingsApp
//
//  Created by MacBook Pro on 23/04/2026.
//

import SwiftUI

struct TextView: View {
    
    let text: LocalizedStringKey
    @State var color: Color
    let colors: [Color] = [
        .myRed,
        .myBlue,
        .myGreen,
        .myYellow,
        .myPurple
//        Color(red: 0, green: 0.5, blue: 0.5),
//        Color(red: 104/255, green: 80/255, blue: 187/255),
//        Color(red: 1, green: 145/255, blue: 0),
//        Color(red: 0.5, green: 0, blue: 0.5),
//        Color(red: 0.5, green: 0.5, blue: 0)
    ]
    
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @Environment(\.verticalSizeClass) var verticalSizeClass
    
    
    var isIPad: Bool {
        horizontalSizeClass == .regular && verticalSizeClass == .regular
    }
    
    var font: Font{
        isIPad ? .largeTitle : .body
    }
    
    var body: some View {
        
        Text(text)
            .font(font)
            .fontWeight(.semibold)
            .padding()
            .foregroundColor(Color.white)
            .background(color.opacity(0.4))
            .cornerRadius(20)
            .shadow(color: color, radius: 5, x: 10, y: 10)
            .onTapGesture {
                color = colors.randomElement()!
            }
    }
}

#Preview {
    TextView(text: "Hi",color: .myYellow)
    TextView(text: "How are you",color: .red)
    TextView(text: "What's your name?",color: .green)
    TextView(text: "I hope you're doing good",color: .blue)
}
