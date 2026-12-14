//
//  CurrencyAPI.swift
//  projekt_finalny_ios
//
//  Created by student on 10/12/2026.
//

import Foundation

enum CurrencyAPIError: LocalizedError {
    case badResponse
    case emptyData

    var errorDescription: String? {
        switch self {
        case .badResponse: return "Serwer NBP zwrócił nieprawidłową odpowiedź."
        case .emptyData:   return "Brak danych o kursach walut."
        }
    }
}

struct CurrencyAPI {

    private let url = URL(string: "https://api.nbp.pl/api/exchangerates/tables/A/?format=json")!

    /// Pobiera aktualną tabelę A kursów średnich NBP.
    func fetchTableA() async throws -> NBPTable {
        let (data, response) = try await URLSession.shared.data(from: url)

        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw CurrencyAPIError.badResponse
        }

        let tables = try JSONDecoder().decode([NBPTable].self, from: data)
        guard let table = tables.first else { throw CurrencyAPIError.emptyData }
        return table
    }
}
