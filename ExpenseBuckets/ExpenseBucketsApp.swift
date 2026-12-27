import SwiftUI
import SwiftData

@main
struct ExpenseBucketsApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Bucket.self, Contribution.self, Expense.self])
    }
}
