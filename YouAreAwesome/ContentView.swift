//
//  ContentView.swift
//  YouAreAwesome
//
//  Created by adrian on 18.12.26.
//
// Cmd + K: Clearing console
// Option + Cmd + P: Restarting preview
// Ctrl + I: Fix indentation
// Option + Code completion: optional parameters will enter all values when pressing enter
// Code completion + cmd + right-arrow-key: when there is a right chevron in code completion, it will expand all available combinations of parameters
// scope: where value is accesible

import SwiftUI

struct ContentView: View {
    // private: limits variable visability, is not shown in any other struct
    @State private var message = ""
    @State private var image = ""
    
    var body: some View {
        VStack {
            Spacer()
            
            Image(systemName: image)
                .resizable()
                .scaledToFit()
                .foregroundStyle(.orange)
            
            Text(message)
                .foregroundStyle(.gray)
                .font(.largeTitle)
                .fontWeight(.light)
            
            Spacer()
            
            Button("Press Me!") {
                // statement in the closure
                // variables and consts are only accesible in the Button View
                let message1 = "You are Awesome!"
                let message2 = "You are Great!"
                let image1 = "hand.thumbsup"
                let image2 = "sun.max.fill"
                
//                if message == message1 {
//                    message = message2
//                    image = image1
//                } else {
//                    message = message1
//                    image = image2
//                }
                
                message = (message == message1 ? message2 : message1)
                
                image = (image == image1 ? image2 : image1)
                    
            }
            .buttonStyle(.borderedProminent)
            .font(.title2)
            .tint(.orange)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
