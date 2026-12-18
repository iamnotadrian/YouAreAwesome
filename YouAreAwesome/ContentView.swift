//
//  ContentView.swift
//  YouAreAwesome
//
//  Created by adrian on 18.12.26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "swift")
                .resizable()
                .scaledToFit()
                .foregroundStyle(.orange)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
