//
//  BaseButton.swift
//  movieapp
//
//  Created by Fatih Akkul on 7.05.2026.
//

import SwiftUI

struct BaseButton: View {
    let onAction: () -> Void
    let title: String
    
    var body: some View {
        Button {
            onAction()
            } label: {
                Text(title)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
            }.buttonStyle(PressableButtonStyle())

    }
       
}


struct PressableButtonStyle: ButtonStyle {

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .opacity(configuration.isPressed ? 0.9 : 1)
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(.easeInOut(duration: 0.15), value: configuration.isPressed)
    }
}

#Preview {
    BaseButton(onAction: {
        print("button tapped")
    }, title: "Contiune")
}
