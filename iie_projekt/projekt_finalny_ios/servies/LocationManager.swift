//
//  LocationManager.swift
//  projekt_finalny_ios
//
//  Created by student on 10/12/2026.
//

import Foundation
import CoreLocation
import Combine

@MainActor
final class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {

    @Published var authorizationStatus: CLAuthorizationStatus
    @Published var city: String?
    @Published var countryName: String?
    @Published var countryCode: String?
    @Published var suggestedCurrency: String?
    @Published var isLocating = false
    @Published var errorMessage: String?

    private let manager = CLLocationManager()
    private let geocoder = CLGeocoder()

    override init() {
        authorizationStatus = manager.authorizationStatus
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyKilometer // wystarczy do ustalenia kraju
    }

    // MARK: - Publiczne API

    func requestLocation() {
        errorMessage = nil
        switch manager.authorizationStatus {
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
        case .authorizedWhenInUse, .authorizedAlways:
            isLocating = true
            manager.requestLocation()
        default:
            errorMessage = "Brak zgody na lokalizację. Włącz ją w Ustawieniach."
        }
    }

    // MARK: - CLLocationManagerDelegate

    nonisolated func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        let status = manager.authorizationStatus
        Task { @MainActor in
            self.authorizationStatus = status
            if status == .authorizedWhenInUse || status == .authorizedAlways {
                self.isLocating = true
                self.manager.requestLocation()
            }
        }
    }

    nonisolated func locationManager(_ manager: CLLocationManager,
                                     didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        Task { @MainActor in
            await self.resolve(location)
        }
    }

    nonisolated func locationManager(_ manager: CLLocationManager,
                                     didFailWithError error: Error) {
        Task { @MainActor in
            self.isLocating = false
            self.errorMessage = "Nie udało się ustalić lokalizacji: \(error.localizedDescription)"
        }
    }

    // MARK: - Geokodowanie: współrzędne -> kraj -> waluta

    private func resolve(_ location: CLLocation) async {
        defer { isLocating = false }
        do {
            let placemarks = try await geocoder.reverseGeocodeLocation(location)
            guard let place = placemarks.first, let code = place.isoCountryCode else {
                errorMessage = "Nie udało się rozpoznać kraju."
                return
            }
            city = place.locality
            countryName = place.country
            countryCode = code
            suggestedCurrency = Self.currencyCode(forCountry: code)
        } catch {
            errorMessage = "Błąd geokodowania: \(error.localizedDescription)"
        }
    }

    /// Szuka dowolnego ustawienia regionalnego dla danego kraju
    /// i zwraca jego walutę (np. "DE" -> "EUR", "CH" -> "CHF").
    static func currencyCode(forCountry isoCode: String) -> String? {
        for identifier in Locale.availableIdentifiers {
            let locale = Locale(identifier: identifier)
            if locale.region?.identifier == isoCode,
               let currency = locale.currency?.identifier {
                return currency
            }
        }
        return nil
    }
}
