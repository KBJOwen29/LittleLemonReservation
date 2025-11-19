//
//  ReservationForm.swift
//  LittleLemon
//
//  Created by STUDENT on 11/19/25.
//

import SwiftUI

struct ReservationForm: View {
    let location: Location
    @EnvironmentObject var appState: AppState
    @StateObject private var viewModel = ReservationFormViewModel()
    @FocusState private var focusedField: Field?
    
    enum Field {
        case name, phone, email, party
    }
    
    private var dateRange: ClosedRange<Date> {
        let start = Calendar.current.startOfDay(for: Date())
        let end = Calendar.current.date(byAdding: .month, value: 3, to: start)!
        return start...end
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                locationHeader
                Divider()
                partySection
                dateTimeSection
                Divider()
                formFields
                specialRequestField
                Divider()
                errorSummary
                confirmButton
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .alert(viewModel.success ? "Success" : "Error", isPresented: $viewModel.showAlert) {
            Button("OK", role: .cancel) {
                if viewModel.success {
                    storeReservation()
                }
            }
        } message: {
            if viewModel.success {
                Text("Reservation confirmed for \(viewModel.name) on \(formattedDate(viewModel.date)).")
            } else {
                Text(viewModel.errors.map { $0.errorDescription ?? "" }.joined(separator: "\n"))
            }
        }
    }
    
    private var locationHeader: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(location.city).font(.title2.bold())
            HStack(spacing: 6) {
                Text(location.neighborhood)
                Text("–")
                Text(location.phone)
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(location.city), \(location.neighborhood), phone \(location.phone)")
    }
    
    private var partySection: some View {
        VStack(alignment: .leading) {
            Text("Party Size").font(.caption.bold())
            TextField("Size", text: $viewModel.partySize)
                .keyboardType(.numberPad)
                .focused($focusedField, equals: .party)
                .textFieldStyle(.roundedBorder)
                .frame(maxWidth: 120)
                .accessibilityLabel("Party Size")
        }
    }
    
    private var dateTimeSection: some View {
        HStack {
            DatePicker("Date", selection: $viewModel.date, in: dateRange, displayedComponents: .date)
                .labelsHidden()
            DatePicker("Time", selection: $viewModel.date, displayedComponents: .hourAndMinute)
                .labelsHidden()
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Reservation date and time")
    }
    
    private var formFields: some View {
        Group {
            labeledField("Name", text: $viewModel.name, field: .name)
            labeledField("Phone", text: $viewModel.phone, field: .phone, keyboard: .phonePad)
            labeledField("Email", text: $viewModel.email, field: .email, keyboard: .emailAddress)
        }
    }
    
    private func labeledField(_ title: String,
                              text: Binding<String>,
                              field: Field,
                              keyboard: UIKeyboardType = .default) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title.uppercased()).font(.caption.bold())
            TextField("Your \(title.lowercased())...", text: text)
                .keyboardType(keyboard)
                .textInputAutocapitalization(field == .email ? .never : .words)
                .autocorrectionDisabled(field == .email)
                .focused($focusedField, equals: field)
                .padding(10)
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .accessibilityLabel(title)
        }
    }
    
    private var specialRequestField: some View {
        TextField("Add any special request (optional)", text: $viewModel.specialRequest, axis: .vertical)
            .padding(12)
            .background(Color(.systemGray6))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .accessibilityLabel("Special Requests")
    }
    
    private var errorSummary: some View {
        Group {
            if !viewModel.errors.isEmpty {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Please fix the following:")
                        .font(.caption.bold())
                    ForEach(viewModel.errors) { err in
                        Text("• \(err.errorDescription ?? "")")
                            .font(.caption)
                            .foregroundColor(.red)
                    }
                }
                .transition(.opacity)
            }
        }
        .animation(.easeInOut, value: viewModel.errors)
    }
    
    private var confirmButton: some View {
        Button {
            viewModel.validate()
        } label: {
            Text("Confirm Reservation")
                .foregroundColor(.white)
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
                .background(viewModel.errors.isEmpty ? Color.blue : Color.orange)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .accessibilityLabel("Confirm Reservation Button")
    }
    
    private func storeReservation() {
        let reservation = Reservation(
            location: location,
            partySize: viewModel.partySizeInt(),
            dateTime: viewModel.date,
            name: viewModel.name,
            phone: viewModel.phone,
            email: viewModel.email,
            specialRequest: viewModel.specialRequest.isEmpty ? nil : viewModel.specialRequest
        )
        appState.add(reservation: reservation)
    }
    
    private func formattedDate(_ date: Date) -> String {
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .short
        return f.string(from: date)
    }
}
