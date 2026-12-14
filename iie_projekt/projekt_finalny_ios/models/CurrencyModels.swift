//
//  CurrencyModels.swift
//  projekt_finalny_ios
//
//  Created by student on 14/12/2026.
//

import Foundation

/// Odpowiedź NBP: https://api.nbp.pl/api/exchangerates/tables/A/?format=json

nonisolated struct NBPTable: Codable, Sendable {
    let table: String
    let no: String
    let effectiveDate: String
    let rates: [NBPRate]
}

nonisolated struct NBPRate: Codable, Sendable {
    let currency: String
    let code: String
    let mid: Double   // ile PLN kosztuje 1 jednostka waluty
}

struct Currency: Identifiable, Hashable {
    let code: String
    let name: String
    let plnValue: Double

    var id: String { code }

    static let pln = Currency(code: "PLN", name: "złoty polski", plnValue: 1.0)
}
