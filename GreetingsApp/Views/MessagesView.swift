//
//  MessagesView.swift
//  GreetingsApp
//
//  Created by MacBook Pro on 23/04/2026.
//

import SwiftUI
import TipKit

struct MessagesView: View {
    let messages: [DataItemModel] = [
        .init(
            text: "Hello my friend",
            color: .myRed),
        
        .init(
            text: "I hope you're doing good",
            color: .myYellow),
        
        .init(
            text: "This is my first app built using SwiftUI",
            color: .myBlue),
        
        .init(
            text: "It has multiple principles used",
            color: .myGreen),
        
        .init(
            text: "I hope you like it",
            color: .myPurple)
        
    ]
    
    private var messagesTip = MessagesTip()
    
    
    var body: some View {
        
        VStack(alignment: .leading) {
            ForEach(messages){DataItem in
                TextView(text: DataItem.text, color: DataItem.color)
            }
        }
        .popoverTip(messagesTip)
    }
}

#Preview {
    MessagesView()
}
