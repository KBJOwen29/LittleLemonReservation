//
//  Location.swift
//  LittleLemon
//
//  Created by STUDENT on 11/19/25.
//

import Foundation

enum Province: String, CaseIterable, Codable {
    case cavite = "Cavite"
    case laguna = "Laguna"
    case batangas = "Batangas"
    case rizal = "Rizal"
    case quezon = "Quezon"
}

struct Location: Identifiable, Hashable, Codable {
    let id = UUID()
    let province: Province
    let city: String
    let neighborhood: String
    let phone: String
}

extension Location {
    static let sample: [Location] = [
        Location(province: .cavite, city: "Tagaytay", neighborhood: "Summit Ridge", phone: "(046) 555-1001"),
        Location(province: .cavite, city: "Imus", neighborhood: "Town Proper", phone: "(046) 555-1002"),
        Location(province: .laguna, city: "Santa Rosa", neighborhood: "Nuvali", phone: "(049) 555-2001"),
        Location(province: .laguna, city: "Calamba", neighborhood: "Crossing", phone: "(049) 555-2002"),
        Location(province: .laguna, city: "Los Baños", neighborhood: "UPLB Area", phone: "(049) 555-2003"),
        Location(province: .batangas, city: "Lipa", neighborhood: "Downtown", phone: "(043) 555-3001"),
        Location(province: .batangas, city: "Batangas City", neighborhood: "Poblacion", phone: "(043) 555-3002"),
        Location(province: .rizal, city: "Antipolo", neighborhood: "Hinulugang Taktak", phone: "(02) 555-4001"),
        Location(province: .rizal, city: "Cainta", neighborhood: "Ortigas Extension", phone: "(02) 555-4002"),
        Location(province: .quezon, city: "Lucena City", neighborhood: "Downtown", phone: "(042) 555-5001"),
        Location(province: .quezon, city: "Tayabas", neighborhood: "Heritage District", phone: "(042) 555-5002")
    ]
}
