//
//  RotateableCircleView.swift
//  GreetingsApp
//
//  Created by MacBook Pro on 27/05/2026.
//

import SwiftUI

struct RotateableCircleView: View {
    
    let lineWidth = 15.0
    let diameter = 75.0
    
    @State private var isRotated: Bool = false
    
    var angularGradient: AngularGradient {
        
        AngularGradient.init(gradient: Gradient(colors: [.pink, .purple, .blue, .orange, .yellow]), center: .center, angle: .zero)
    }
    
    var angle: Angle {
        isRotated ? .zero : Angle(degrees: 360)
    }
    
    var body: some View {
        Circle()
            .strokeBorder(angularGradient,
                lineWidth: lineWidth)
            .rotationEffect(angle)
            .frame(width: diameter, height: diameter)
            .onTapGesture {
                withAnimation {
                    isRotated.toggle()
                }
            }
    }
}

#Preview {
    RotateableCircleView()
}
