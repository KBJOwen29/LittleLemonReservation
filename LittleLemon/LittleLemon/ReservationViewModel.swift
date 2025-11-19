//
//  ReservationViewModel.swift
//  LittleLemon
//
//  Created by STUDENT on 11/19/25.
//

import Foundation
import Combine
import RegexBuilder

enum ReservationValidationError: LocalizedError, Identifiable {
    var id: String { errorDescription ?? UUID().uuidString }
    case partySize
    case name
    case phone
    case email
    
    var errorDescription: String? {
        switch self {
        case .partySize: return "Party size must be a number between 1 and 20."
        case .name: return "Name must contain only letters and be at least 3 characters."
        case .phone: return "Phone cannot be blank."
        case .email: return "Email format is invalid."
        }
    }
}

final class ReservationFormViewModel: ObservableObject {
    @Published var partySize: String = "1"
    @Published var date: Date = Date()
    @Published var name: String = ""
    @Published var phone: String = ""
    @Published var email: String = ""
    @Published var specialRequest: String = ""
    
    @Published var errors: [ReservationValidationError] = []
    @Published var showAlert: Bool = false
    @Published var success: Bool = false
    
    func validate() {
        errors.removeAll()
        // Party size
        if let size = Int(partySize), !(1...20).contains(size) {
            errors.append(.partySize)
        } else if Int(partySize) == nil {
            errors.append(.partySize)
        }
        // Name
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let letters = CharacterSet.letters.union(.whitespaces)
        if trimmed.count < 3 || !CharacterSet(charactersIn: trimmed).isSubset(of: letters) {
            errors.append(.name)
        }
        // Phone
        if phone.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            errors.append(.phone)
        }
        // Email (simplified)
        let emailRegex = try! NSRegularExpression(pattern: "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")
        if emailRegex.firstMatch(in: email, range: NSRange(location: 0, length: email.count)) == nil {
            errors.append(.email)
        }
        success = errors.isEmpty
        showAlert = true
    }
    
    func partySizeInt() -> Int {
        Int(partySize) ?? 1
    }
}
