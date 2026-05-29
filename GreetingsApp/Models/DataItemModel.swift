//
//  DataItemModel.swift
//  GreetingsApp
//
//  Created by MacBook Pro on 23/04/2026.
//

import SwiftUI

struct DataItemModel: Identifiable{
    let id = UUID()
    let text: LocalizedStringKey
    let color: Color
}
