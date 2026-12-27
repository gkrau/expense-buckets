import SwiftUI
import SwiftData

struct AddExpenseView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    @Query(sort: \Bucket.name) private var buckets: [Bucket]

    @State private var title = ""
    @State private var amount = ""
    @State private var date = Date()
    @State private var category = ExpenseCategory.other
    @State private var selectedBucketUUID: UUID?

    private var isValid: Bool {
        guard !title.trimmingCharacters(in: .whitespaces).isEmpty else { return false }
        guard let value = Double(amount) else { return false }
        return value > 0
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Expense") {
                    TextField("Title", text: $title)
                    TextField("Amount", text: $amount)
                        .keyboardType(.decimalPad)
                    DatePicker("Date", selection: $date, displayedComponents: .date)
                    Picker("Category", selection: $category) {
                        ForEach(ExpenseCategory.allCases, id: \.self) { option in
                            Text(option.rawValue).tag(option)
                        }
                    }
                }

                Section("Pay from") {
                    Picker("Bucket", selection: $selectedBucketUUID) {
                        Text("General wallet").tag(nil as UUID?)
                        ForEach(buckets) { bucket in
                            Text(bucket.name).tag(Optional(bucket.uuid))
                        }
                    }
                    Text("Choose a bucket to deduct this expense from its saved amount.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("New Expense")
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
        let expense = Expense(
            title: title.trimmingCharacters(in: .whitespaces),
            amount: Double(amount) ?? 0,
            date: date,
            category: category.rawValue,
            bucketUUID: selectedBucketUUID
        )
        context.insert(expense)
        dismiss()
    }
}
