//
//  LeafletMapView.swift
//  projekt_finalny_ios
//
//  Created by student on 14/12/2026.
//

import SwiftUI
import WebKit

/// Mapa Leaflet (biblioteka JS) z kafelkami OpenStreetMap, osadzona w WKWebView.
struct LeafletMapView: UIViewRepresentable {

    let latitude: Double
    let longitude: Double
    let title: String

    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> WKWebView {
        WKWebView(frame: .zero)
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        // Przeładuj stronę tylko wtedy, gdy zmieniła się lokalizacja
        let key = "\(latitude),\(longitude)"
        guard context.coordinator.lastKey != key else { return }
        context.coordinator.lastKey = key

        // baseURL sprawia, że zapytania o kafelki OSM mają nagłówek Referer
        webView.loadHTMLString(html, baseURL: URL(string: "https://projekt-finalny-ios.example"))
    }

    final class Coordinator {
        var lastKey: String?
    }

    private var html: String {
        """
        <!DOCTYPE html>
        <html>
        <head>
          <meta name="viewport" content="width=device-width, initial-scale=1.0">
          <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>
          <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
          <style>
            html, body, #map { height: 100%; margin: 0; padding: 0; }
          </style>
        </head>
        <body>
          <div id="map"></div>
          <script>
            var map = L.map('map').setView([\(latitude), \(longitude)], 6);
            L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
              maxZoom: 19,
              attribution: '&copy; OpenStreetMap contributors'
            }).addTo(map);
            L.marker([\(latitude), \(longitude)]).addTo(map)
              .bindPopup('\(title)').openPopup();
          </script>
        </body>
        </html>
        """
    }
}
