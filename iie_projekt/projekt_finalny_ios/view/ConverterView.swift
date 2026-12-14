import SwiftUI

struct ConverterView: View {

    @EnvironmentObject var viewModel: CurrencyViewModel
    @EnvironmentObject var location: LocationManager
    var body: some View {
        NavigationStack {
            Form {
                if let code = location.suggestedCurrency,
                   let country = location.countryName {
                    Section {
                        Label("Jesteś w: \(country). Sugerowana waluta: \(code)",
                              systemImage: "location.fill")
                            .font(.subheadline)
                        if viewModel.currency(for: code) != nil {
                            Button("Przelicz na \(code)") { viewModel.toCode = code }
                        }
                    }
                }
                Section("Kwota") {
                    TextField("Wpisz kwotę", text: $viewModel.amount)
                        .keyboardType(.decimalPad)
                        .font(.title2)
                }

                Section("Waluty") {
                    currencyPicker("Z", selection: $viewModel.fromCode)

                    Button {
                        viewModel.swapCurrencies()
                    } label: {
                        Label("Zamień waluty", systemImage: "arrow.up.arrow.down")
                    }

                    currencyPicker("Na", selection: $viewModel.toCode)
                }

                Section("Wynik") {
                    if viewModel.isLoading {
                        ProgressView("Pobieranie kursów…")
                    } else if let result = viewModel.result {
                        Text("\(result, specifier: "%.2f") \(viewModel.toCode)")
                            .font(.title.bold())
                        if let rate = viewModel.unitRate {
                            Text("1 \(viewModel.fromCode) = \(rate, specifier: "%.4f") \(viewModel.toCode)")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    } else {
                        Text("Wpisz poprawną kwotę")
                            .foregroundStyle(.secondary)
                    }

                    if !viewModel.effectiveDate.isEmpty {
                        Text("Kursy NBP z dnia \(viewModel.effectiveDate)")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }

                if let error = viewModel.errorMessage {
                    Section {
                        Text(error).foregroundStyle(.red)
                        Button("Spróbuj ponownie") {
                            Task { await viewModel.loadRates() }
                        }
                    }
                }
            }
            .navigationTitle("CurrencyApp")
        }
    }

    private func currencyPicker(_ title: String, selection: Binding<String>) -> some View {
        Picker(title, selection: selection) {
            ForEach(viewModel.currencies) { currency in
                Text("\(currency.code) – \(currency.name)").tag(currency.code)
            }
        }
    }
}
