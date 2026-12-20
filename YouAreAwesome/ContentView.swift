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

import SwiftUI

struct ContentView: View {
    // private: limits variable visability, is not shown in any other struct
    @State private var message = "I Am A Programmer"
    
    var body: some View {
        VStack {
            Spacer()
            
            Image(systemName: "swift")
                .resizable()
                .scaledToFit()
                .foregroundStyle(.orange)
                .frame(width: 200, height: 200)
            
            Spacer()
            
            Text(message)
                .foregroundStyle(.gray)
                .font(.largeTitle)
                .fontWeight(.light)
            
            HStack {
                // Trailing closure, last part of statement is a closure {}
                Button("Awesome!") {
                    // statement in the closure
                    message = "Awesome!"
                }
                
                Button("Great!") {
                    // statement in the closure
                    message = "Great!"
                }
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
