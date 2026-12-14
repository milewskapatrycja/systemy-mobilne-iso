//
//  MapView.swift
//  projekt_finalny_ios
//
//  Created by student on 14/12/2026.
//

import SwiftUI

struct MapView: View {

    @EnvironmentObject var viewModel: CurrencyViewModel

    private var capital: CapitalCity? {
        CapitalData.byCurrency[viewModel.toCode]
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("Waluta", selection: $viewModel.toCode) {
                    ForEach(viewModel.currencies) { currency in
                        Text("\(currency.code) – \(currency.name)").tag(currency.code)
                    }
                }
                .pickerStyle(.menu)
                .padding()

                if let capital {
                    VStack(spacing: 2) {
                        Text(capital.city).font(.title2.bold())
                        Text(capital.country)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.bottom, 8)

                    LeafletMapView(latitude: capital.latitude,
                                   longitude: capital.longitude,
                                   title: capital.city)
                } else {
                    ContentUnavailableView("Brak stolicy",
                                           systemImage: "map",
                                           description: Text("Dla waluty \(viewModel.toCode) nie ma przypisanej stolicy."))
                }
            }
            .navigationTitle("Stolica waluty")
        }
    }
}
