import SwiftUI
import SwiftData

struct AddBucketView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var goal = ""

    private var isValid: Bool {
        guard !name.trimmingCharacters(in: .whitespaces).isEmpty else { return false }
        return goal.isEmpty || Double(goal) != nil
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Bucket") {
                    TextField("Name (e.g. Rent)", text: $name)
                    TextField("Goal amount (optional)", text: $goal)
                        .keyboardType(.decimalPad)
                }
                Section {
                    Text("Add money to this bucket whenever you save. Expenses paid from the bucket are deducted from its saved amount.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("New Bucket")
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
        let bucket = Bucket(
            name: name.trimmingCharacters(in: .whitespaces),
            goalAmount: Double(goal)
        )
        context.insert(bucket)
        dismiss()
    }
}
