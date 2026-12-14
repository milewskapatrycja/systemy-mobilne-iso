//
//  ContentView.swift
//  projekt_finalny_ios
//
//  Created by student on 10/12/2026.
//

import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = CurrencyViewModel()
    @StateObject private var location = LocationManager()

    var body: some View {
        TabView {
            ConverterView()
                .tabItem { Label("Przelicznik", systemImage: "arrow.left.arrow.right") }

            RatesView()
                .tabItem { Label("Kursy", systemImage: "list.bullet") }
            
            MapView()
                .tabItem { Label("Mapa", systemImage: "map") }

            LocationView()
                .tabItem { Label("Lokalizacja", systemImage: "location") }
        }
        .environmentObject(viewModel)
        .environmentObject(location)
        .task {
            await viewModel.loadRates()
            location.requestLocation()   // przy pierwszym uruchomieniu zapyta o zgodę
        }
        // Po wykryciu lokalizacji ustaw sugerowaną walutę jako docelową
        // (tylko jeśli NBP ją publikuje i to nie PLN)
        .onChange(of: location.suggestedCurrency) { _, code in
            if let code, code != "PLN", viewModel.currency(for: code) != nil {
                viewModel.toCode = code
            }
        }
    }
}

#Preview {
    ContentView()
}
