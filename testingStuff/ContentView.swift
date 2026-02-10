//
//  ContentView.swift
//  testingStuff
//
//  Created by Sukya Williams on 2/8/26.
//

import SwiftUI

struct ContentView: View {
    @State private var output: String = "Tap the button to run the model"
    @State private var isRunning = false

    var body: some View {
        VStack(spacing: 20) {
            ScrollView {
                Text(output)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
            }

            Button(isRunning ? "Running…" : "Run Model") {
                isRunning = true
                output = "Running model… check Xcode console"

                Task {
                    let result = await runModel()
                    output = result
                    isRunning = false
                }
            }
            .disabled(isRunning)
        }
        .padding()
    }
}

