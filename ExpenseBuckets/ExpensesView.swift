import SwiftUI
import SwiftData

struct ExpensesView: View {
    @Query(sort: \Expense.date, order: .reverse) private var expenses: [Expense]

    @State private var showAddSheet = false

    private var totalSpent: Double {
        expenses.reduce(0) { $0 + $1.amount }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack {
                        Text("Total spent")
                        Spacer()
                        Text(totalSpent, format: .currency(code: "USD"))
                    }
                    .font(.headline)
                }

                Section("Expenses") {
                    if expenses.isEmpty {
                        Text("No expenses yet. Tap + to add your first one.")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(expenses) { expense in
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(expense.title)
                                    Text(expense.date, format: .dateTime.month().day())
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                Text(expense.amount, format: .currency(code: "USD"))
                            }
                        }
                    }
                }
            }
            .navigationTitle("Expenses")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddSheet) {
                AddExpenseView()
            }
        }
    }
}
