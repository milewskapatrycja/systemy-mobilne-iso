import SwiftUI

struct RatesView: View {

    @EnvironmentObject var viewModel: CurrencyViewModel
    @State private var search = ""

    private var filtered: [Currency] {
        let list = viewModel.currencies.filter { $0.code != "PLN" }
        guard !search.isEmpty else { return list }
        return list.filter {
            $0.code.localizedCaseInsensitiveContains(search) ||
            $0.name.localizedCaseInsensitiveContains(search)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(filtered) { currency in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(currency.code).font(.headline)
                            Text(currency.name)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        Text("\(currency.plnValue, specifier: "%.4f") PLN")
                            .monospacedDigit()
                    }
                }
            }
            .overlay {
                if viewModel.isLoading && viewModel.currencies.count <= 1 {
                    ProgressView()
                }
            }
            .searchable(text: $search, prompt: "Szukaj waluty")
            .refreshable { await viewModel.loadRates() }
            .navigationTitle("Kursy NBP")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    if !viewModel.effectiveDate.isEmpty {
                        Text(viewModel.effectiveDate)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
    }
}
