//
//  ContentView.swift
//  projekt_finalny_ios
//
//  Created by student on 10/12/2026.
//

import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = CurrencyViewModel()

    var body: some View {
        TabView {
            ConverterView()
                .tabItem { Label("Przelicznik", systemImage: "arrow.left.arrow.right") }
            RatesView()
                .tabItem { Label("Kursy", systemImage: "list.bullet") }
        }
        .environmentObject(viewModel)
        .task { await viewModel.loadRates() }
    }
}

#Preview {
    ContentView()
}
