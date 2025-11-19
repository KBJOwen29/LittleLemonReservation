//
//  AppState.swift
//  LittleLemon
//
//  Created by STUDENT on 11/19/25.
//

import Foundation
import Combine

final class AppState: ObservableObject {
    @Published var selectedLocation: Location?
    @Published var reservations: [Reservation] = []
    
    func add(reservation: Reservation) {
        reservations.append(reservation)
    }
}

struct Reservation: Identifiable, Codable {
    let id = UUID()
    let location: Location
    let partySize: Int
    let dateTime: Date
    let name: String
    let phone: String
    let email: String
    let specialRequest: String?
}
