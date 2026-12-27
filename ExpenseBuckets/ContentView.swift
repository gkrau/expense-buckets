import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            ExpensesView()
                .tabItem {
                    Label("Expenses", systemImage: "creditcard")
                }
            BucketsView()
                .tabItem {
                    Label("Buckets", systemImage: "archivebox")
                }
        }
    }
}
