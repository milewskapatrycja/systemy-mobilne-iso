//
//  ContentView.swift
//  projekt_finalny_ios
//
//  Created by student on 10/12/2026.
//


import SwiftUI

struct ContentView: View {

    @State private var amount = "100"
    @State private var selectedFrom = "PLN"
    @State private var selectedTo = "EUR"

    private let currencies = ["PLN", "EUR", "USD", "GBP", "CHF"]

    var body: some View {

        NavigationStack {
            ZStack {
                Color(red: 0.95, green: 0.97, blue: 1.0)
                    .ignoresSafeArea()

                VStack(spacing: 25) {

                    VStack(spacing: 8) {
                        Image(systemName: "globe.europe.africa.fill")
                            .font(.system(size: 45))
                            .foregroundColor(.blue)

                        Text("CurrencyApp")
                            .font(.largeTitle)
                            .fontWeight(.bold)

                        Text("Twój inteligentny przelicznik walut")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.top, 25)

                    VStack(alignment: .leading, spacing: 15) {

                        Text("Kwota do przeliczenia")
                            .font(.headline)

                        TextField("Wpisz kwotę", text: $amount)
                            .keyboardType(.decimalPad)
                            .font(.title)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)

                        Text("Waluta początkowa")
                            .font(.headline)

                        Picker("Z", selection: $selectedFrom) {
                            ForEach(currencies, id: \.self) { currency in
                                Text(currency).tag(currency)
                            }
                        }
                        .pickerStyle(.menu)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)

                        Image(systemName: "arrow.down.up")
                            .font(.title2)
                            .foregroundColor(.blue)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 5)

                        Text("Waluta docelowa")
                            .font(.headline)

                        Picker("Do", selection: $selectedTo) {
                            ForEach(currencies, id: \.self) { currency in
                                Text(currency).tag(currency)
                            }
                        }
                        .pickerStyle(.menu)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)

                    }
                    .padding()
                    .background(Color.white.opacity(0.7))
                    .cornerRadius(20)

                    Button {
                        let temporary = selectedFrom
                        selectedFrom = selectedTo
                        selectedTo = temporary
                    } label: {
                        Label("Zamień waluty", systemImage: "arrow.left.arrow.right")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(15)
                    }

                    Spacer()
                }
                .padding()
            }
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    ContentView()
}
