//
//  CapitalCity.swift
//  projekt_finalny_ios
//
//  Created by student on 14/12/2026.
//

import Foundation

struct CapitalCity {
    let city: String
    let country: String
    let latitude: Double
    let longitude: Double
}

enum CapitalData {

    /// Stolica kraju (lub głównego kraju) emitującego daną walutę.
    static let byCurrency: [String: CapitalCity] = [
        "PLN": CapitalCity(city: "Warszawa",   country: "Polska",          latitude: 52.2297,  longitude: 21.0122),
        "EUR": CapitalCity(city: "Bruksela",   country: "Strefa euro",     latitude: 50.8503,  longitude: 4.3517),
        "USD": CapitalCity(city: "Waszyngton", country: "USA",             latitude: 38.9072,  longitude: -77.0369),
        "GBP": CapitalCity(city: "Londyn",     country: "Wielka Brytania", latitude: 51.5074,  longitude: -0.1278),
        "CHF": CapitalCity(city: "Berno",      country: "Szwajcaria",      latitude: 46.9480,  longitude: 7.4474),
        "JPY": CapitalCity(city: "Tokio",      country: "Japonia",         latitude: 35.6762,  longitude: 139.6503),
        "AUD": CapitalCity(city: "Canberra",   country: "Australia",       latitude: -35.2809, longitude: 149.1300),
        "CAD": CapitalCity(city: "Ottawa",     country: "Kanada",          latitude: 45.4215,  longitude: -75.6972),
        "NZD": CapitalCity(city: "Wellington", country: "Nowa Zelandia",   latitude: -41.2866, longitude: 174.7756),
        "HKD": CapitalCity(city: "Hongkong",   country: "Hongkong",        latitude: 22.3193,  longitude: 114.1694),
        "SGD": CapitalCity(city: "Singapur",   country: "Singapur",        latitude: 1.3521,   longitude: 103.8198),
        "THB": CapitalCity(city: "Bangkok",    country: "Tajlandia",       latitude: 13.7563,  longitude: 100.5018),
        "HUF": CapitalCity(city: "Budapeszt",  country: "Węgry",           latitude: 47.4979,  longitude: 19.0402),
        "UAH": CapitalCity(city: "Kijów",      country: "Ukraina",         latitude: 50.4501,  longitude: 30.5234),
        "CZK": CapitalCity(city: "Praga",      country: "Czechy",          latitude: 50.0755,  longitude: 14.4378),
        "DKK": CapitalCity(city: "Kopenhaga",  country: "Dania",           latitude: 55.6761,  longitude: 12.5683),
        "ISK": CapitalCity(city: "Reykjavik",  country: "Islandia",        latitude: 64.1466,  longitude: -21.9426),
        "NOK": CapitalCity(city: "Oslo",       country: "Norwegia",        latitude: 59.9139,  longitude: 10.7522),
        "SEK": CapitalCity(city: "Sztokholm",  country: "Szwecja",         latitude: 59.3293,  longitude: 18.0686),
        "RON": CapitalCity(city: "Bukareszt",  country: "Rumunia",         latitude: 44.4268,  longitude: 26.1025),
        "TRY": CapitalCity(city: "Ankara",     country: "Turcja",          latitude: 39.9334,  longitude: 32.8597),
        "ILS": CapitalCity(city: "Jerozolima", country: "Izrael",          latitude: 31.7683,  longitude: 35.2137),
        "CLP": CapitalCity(city: "Santiago",   country: "Chile",           latitude: -33.4489, longitude: -70.6693),
        "PHP": CapitalCity(city: "Manila",     country: "Filipiny",        latitude: 14.5995,  longitude: 120.9842),
        "MXN": CapitalCity(city: "Meksyk",     country: "Meksyk",          latitude: 19.4326,  longitude: -99.1332),
        "ZAR": CapitalCity(city: "Pretoria",   country: "RPA",             latitude: -25.7479, longitude: 28.2293),
        "BRL": CapitalCity(city: "Brasília",   country: "Brazylia",        latitude: -15.7939, longitude: -47.8828),
        "MYR": CapitalCity(city: "Kuala Lumpur", country: "Malezja",       latitude: 3.1390,   longitude: 101.6869),
        "IDR": CapitalCity(city: "Dżakarta",   country: "Indonezja",       latitude: -6.2088,  longitude: 106.8456),
        "INR": CapitalCity(city: "Nowe Delhi", country: "Indie",           latitude: 28.6139,  longitude: 77.2090),
        "KRW": CapitalCity(city: "Seul",       country: "Korea Południowa", latitude: 37.5665, longitude: 126.9780),
        "CNY": CapitalCity(city: "Pekin",      country: "Chiny",           latitude: 39.9042,  longitude: 116.4074)
    ]
}
