import SwiftUI
import SwiftData

struct BucketDetailView: View {
    let bucket: Bucket

    @Query(sort: \Contribution.date, order: .reverse) private var contributions: [Contribution]
    @Query(sort: \Expense.date, order: .reverse) private var expenses: [Expense]

    @State private var showContributionSheet = false
    @State private var showExpenseSheet = false

    private var myContributions: [Contribution] {
        contributions.filter { $0.bucketUUID == bucket.uuid }
    }

    private var myExpenses: [Expense] {
        expenses.filter { $0.bucketUUID == bucket.uuid }
    }

    private var saved: Double {
        bucket.savedAmount(contributions: contributions, expenses: expenses)
    }

    var body: some View {
        List {
            Section {
                HStack {
                    Text("Saved")
                    Spacer()
                    Text(saved, format: .currency(code: "USD"))
                        .font(.headline)
                }
                if let goal = bucket.goalAmount {
                    HStack {
                        Text("Goal")
                        Spacer()
                        Text(goal, format: .currency(code: "USD"))
                    }
                    ProgressView(value: bucket.goalProgress(contributions: contributions, expenses: expenses))
                }
            }

            Section("Contributions") {
                if myContributions.isEmpty {
                    Text("No money added yet.")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(myContributions) { contribution in
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(contribution.date, format: .dateTime.month().day().year())
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                if !contribution.note.isEmpty {
                                    Text(contribution.note)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            Spacer()
                            Text(contribution.amount, format: .currency(code: "USD"))
                        }
                    }
                }
                Button {
                    showContributionSheet = true
                } label: {
                    Label("Add contribution", systemImage: "plus.circle")
                }
            }

            Section("Expenses paid from this bucket") {
                if myExpenses.isEmpty {
                    Text("No expenses paid from this bucket yet.")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(myExpenses) { expense in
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
                Button {
                    showExpenseSheet = true
                } label: {
                    Label("Pay expense from bucket", systemImage: "plus.circle")
                }
            }
        }
        .navigationTitle(bucket.name)
        .sheet(isPresented: $showContributionSheet) {
            AddContributionView(bucket: bucket)
        }
        .sheet(isPresented: $showExpenseSheet) {
            AddExpenseView()
        }
    }
}
