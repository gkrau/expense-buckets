import SwiftUI
import SwiftData

struct AddContributionView: View {
    let bucket: Bucket

    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    @State private var amount = ""
    @State private var date = Date()
    @State private var note = ""

    private var isValid: Bool {
        guard let value = Double(amount) else { return false }
        return value > 0
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Contribution") {
                    TextField("Amount", text: $amount)
                        .keyboardType(.decimalPad)
                    DatePicker("Date", selection: $date, displayedComponents: .date)
                    TextField("Note (optional)", text: $note)
                }
                Section {
                    Text("Adding money to \(bucket.name).")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Add Contribution")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") { save() }
                        .disabled(!isValid)
                }
            }
        }
    }

    private func save() {
        let contribution = Contribution(
            amount: Double(amount) ?? 0,
            date: date,
            note: note,
            bucketUUID: bucket.uuid
        )
        context.insert(contribution)
        dismiss()
    }
}
