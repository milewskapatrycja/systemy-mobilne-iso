import SwiftUI
import CoreLocation

struct LocationView: View {

    @EnvironmentObject var viewModel: CurrencyViewModel
    @EnvironmentObject var location: LocationManager

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "location.circle.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(.blue)

                if let country = location.countryName {
                    VStack(spacing: 6) {
                        if let city = location.city {
                            Text(city).font(.title2.bold())
                        }
                        Text(country).foregroundStyle(.secondary)
                    }
                }

                if let code = location.suggestedCurrency {
                    VStack(spacing: 10) {
                        Text("Sugerowana waluta")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Text(code).font(.largeTitle.bold())

                        if viewModel.currency(for: code) != nil {
                            Button("Ustaw jako walutę docelową") {
                                viewModel.toCode = code
                            }
                            .buttonStyle(.borderedProminent)
                        } else {
                            Text("NBP nie publikuje kursu tej waluty w tabeli A.")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                if location.isLocating {
                    ProgressView("Ustalanie lokalizacji…")
                }

                if let error = location.errorMessage {
                    Text(error)
                        .foregroundStyle(.red)
                        .multilineTextAlignment(.center)
                }

                Button {
                    location.requestLocation()
                } label: {
                    Label("Wykryj moją lokalizację", systemImage: "location.fill")
                }
                .buttonStyle(.bordered)

                Spacer()
            }
            .padding()
            .navigationTitle("Lokalizacja")
        }
    }
}
