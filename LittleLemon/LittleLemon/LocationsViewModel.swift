//
//  LocationsViewModel.swift
//  LittleLemon
//
//  Created by STUDENT on 11/19/25.
//

import Foundation
import Combine

final class LocationsViewModel: ObservableObject {
    @Published var allLocations: [Location] = Location.sample
    @Published var searchText: String = ""
    @Published var filtered: [Location] = []
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        $searchText
            .removeDuplicates()
            .debounce(for: .milliseconds(250), scheduler: DispatchQueue.main)
            .combineLatest($allLocations)
            .map { query, locations in
                guard !query.isEmpty else { return locations }
                return locations.filter {
                    $0.city.lowercased().contains(query.lowercased()) ||
                    $0.province.rawValue.lowercased().contains(query.lowercased())
                }
            }
            .assign(to: &$filtered)
        
        // Initial state
        filtered = allLocations
    }
}
