//
//  CurrencyViewModel.swift
//  projekt_finalny_ios
//
//  Created by student on 14/12/2026.
//

import Foundation
import Combine

@MainActor
final class CurrencyViewModel: ObservableObject {

    @Published var currencies: [Currency] = [.pln]
    @Published var effectiveDate: String = ""
    @Published var isLoading = false
    @Published var errorMessage: String?

    @Published var amount: String = "100"
    @Published var fromCode: String = "PLN"
    @Published var toCode: String = "EUR"

    private let api = CurrencyAPI()

    // MARK: - Dane

    func loadRates() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let table = try await api.fetchTableA()
            var list = table.rates.map {
                Currency(code: $0.code, name: $0.currency, plnValue: $0.mid)
            }
            list.sort { $0.code < $1.code }
            list.insert(.pln, at: 0)

            currencies = list
            effectiveDate = table.effectiveDate
        } catch {
            errorMessage = "Nie udało się pobrać kursów: \(error.localizedDescription)"
        }
    }

    // MARK: - Przeliczanie

    func currency(for code: String) -> Currency? {
        currencies.first { $0.code == code }
    }

    var parsedAmount: Double? {
        Double(amount.replacingOccurrences(of: ",", with: ".")
            .trimmingCharacters(in: .whitespaces))
    }

    /// kwota * (PLN za 1 jednostkę "z") / (PLN za 1 jednostkę "do")
    var result: Double? {
        guard let value = parsedAmount,
              let from = currency(for: fromCode),
              let to = currency(for: toCode) else { return nil }
        return value * from.plnValue / to.plnValue
    }

    /// Kurs 1 jednostki waluty źródłowej wyrażony w walucie docelowej.
    var unitRate: Double? {
        guard let from = currency(for: fromCode),
              let to = currency(for: toCode) else { return nil }
        return from.plnValue / to.plnValue
    }

    func swapCurrencies() {
        swap(&fromCode, &toCode)
    }

    func reset() {
        amount = "100"
    }
}
