//
//  LocationsView.swift
//  LittleLemon
//
//  Created by STUDENT on 11/19/25.
//

import SwiftUI

struct LocationsView: View {
    @EnvironmentObject var appState: AppState
    @StateObject private var viewModel = LocationsViewModel()
    
    var headerText: String {
        appState.selectedLocation == nil ? NSLocalizedString("Select a location", comment: "") : NSLocalizedString("Reservation Details", comment: "")
    }
    
    var grouped: [Province: [Location]] {
        Dictionary(grouping: viewModel.filtered, by: { $0.province })
    }
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 8) {
                LogoView()
                Text(headerText)
                    .font(.callout)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 10)
                    .frame(maxWidth: .infinity)
                    .background(Color(.systemGray5))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .accessibilityLabel(headerText)
                
                List {
                    ForEach(Province.allCases, id: \.self) { province in
                        if let locations = grouped[province] {
                            Section(province.rawValue) {
                                ForEach(locations) { location in
                                    NavigationLink(value: location) {
                                        LocationRow(location: location)
                                    }
                                }
                            }
                        }
                    }
                }
                .listStyle(.insetGrouped)
                .animation(.default, value: viewModel.filtered)
            }
            .padding(.horizontal)
            .searchable(text: $viewModel.searchText)
            .navigationDestination(for: Location.self) { location in
                ReservationForm(location: location)
                    .onAppear { appState.selectedLocation = location }
            }
            .navigationTitle("Locations")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Clear") { viewModel.searchText = "" }
                        .accessibilityLabel("Clear Search")
                }
            }
        }
    }
}

struct LocationRow: View {
    let location: Location
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(location.city)
                .font(.headline)
            HStack(spacing: 6) {
                Text(location.neighborhood)
                Text("–")
                Text(location.phone)
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(location.city), \(location.neighborhood), phone \(location.phone)")
    }
}
