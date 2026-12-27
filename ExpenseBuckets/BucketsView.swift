import SwiftUI
import SwiftData

struct BucketsView: View {
    @Query(sort: \Bucket.createdAt) private var buckets: [Bucket]
    @Query private var contributions: [Contribution]
    @Query private var expenses: [Expense]

    @State private var showAddSheet = false

    var body: some View {
        NavigationStack {
            List {
                if buckets.isEmpty {
                    Text("No buckets yet. Create one to start saving for rent, tuition, or anything else.")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(buckets) { bucket in
                        NavigationLink {
                            BucketDetailView(bucket: bucket)
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(bucket.name)
                                    if let goal = bucket.goalAmount {
                                        Text("Goal")
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                        Text(goal, format: .currency(code: "USD"))
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                                Spacer()
                                VStack(alignment: .trailing, spacing: 2) {
                                    Text(bucket.savedAmount(contributions: contributions, expenses: expenses), format: .currency(code: "USD"))
                                        .font(.headline)
                                    if let goal = bucket.goalAmount, goal > 0 {
                                        Text("\(Int(bucket.goalProgress(contributions: contributions, expenses: expenses) * 100))% of goal")
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Buckets")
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
                AddBucketView()
            }
        }
    }
}
