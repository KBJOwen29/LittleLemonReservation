//
//  MainView.swift
//  LittleLemon
//
//  Created by STUDENT on 11/19/25.
//

import SwiftUI

struct MainView: View {
    @EnvironmentObject var appState: AppState
    @State private var selection: Int = 0
    
    var body: some View {
        TabView(selection: $selection) {
            LocationsView()
                .tabItem {
                    Label("Locations", systemImage: "fork.knife")
                }
                .tag(0)
            
            NavigationStack {
                if let location = appState.selectedLocation {
                    ReservationForm(location: location)
                } else {
                    VStack(spacing: 24) {
                        LogoView(size: 48)
                        Text("Select a location from the Locations tab first.")
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                    .navigationTitle("Reservation")
                }
            }
            .tabItem {
                Label("Reservation", systemImage: "calendar.badge.plus")
            }
            .tag(1)
            .disabled(appState.selectedLocation == nil)
            
            ReservationsHistoryView()
                .tabItem {
                    Label("History", systemImage: "clock.arrow.circlepath")
                }
                .tag(2)
        }
        .onChange(of: appState.selectedLocation) { _ in
            if appState.selectedLocation != nil {
                selection = 1
            }
        }
    }
}

struct ReservationsHistoryView: View {
    @EnvironmentObject var appState: AppState
    var body: some View {
        NavigationStack {
            List {
                ForEach(appState.reservations) { reservation in
                    VStack(alignment: .leading) {
                        Text(reservation.location.city)
                            .font(.headline)
                        Text("\(reservation.partySize) people – \(formattedDate(reservation.dateTime))")
                            .font(.caption)
                        if let note = reservation.specialRequest {
                            Text("Note: \(note)").font(.caption2).foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("History")
        }
    }
    
    private func formattedDate(_ date: Date) -> String {
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .short
        return f.string(from: date)
    }
}

#Preview {
    MainView()
        .environmentObject(AppState())
}
