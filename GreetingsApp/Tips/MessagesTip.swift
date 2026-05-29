//
//  MessagesTip.swift
//  GreetingsApp
//
//  Created by MacBook Pro on 29/05/2026.
//

import Foundation
import TipKit

struct MessagesTip: Tip {
    
    var title: Text {
        Text("Click on the messages")
    }
    var message: Text? {
        Text("Colours will randomly change on tapping")
    }
    var asset: Image? {
        Image(systemName: "lightbulb.max")
    }
}



