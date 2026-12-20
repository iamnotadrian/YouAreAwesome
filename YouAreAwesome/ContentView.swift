//
//  ContentView.swift
//  YouAreAwesome
//
//  Created by adrian on 18.12.26.
//
// Cmd + K: Clearing console
// Option + Cmd + P: Restarting preview

import SwiftUI

struct ContentView: View {
    // private: limits variable visability, is not shown in any other struct
    @State private var message = "I am a programmer"
    
    var body: some View {
        VStack {
            Image(systemName: "swift")
                .resizable()
                .scaledToFit()
                .foregroundStyle(.orange)
            
            Text(message)
                .foregroundStyle(.gray)
                .font(.largeTitle.bold())
            
            // Trailing closure, last part of statement is a closure {}
            Button("Click Me!") {
                // statement in the closure
                message = "Awesome"
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
