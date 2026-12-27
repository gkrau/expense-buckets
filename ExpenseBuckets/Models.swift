import Foundation
import SwiftData

enum ExpenseCategory: String, CaseIterable, Hashable {
    case food = "Food"
    case transport = "Transport"
    case housing = "Housing"
    case leisure = "Leisure"
    case other = "Other"
}

@Model
final class Bucket {
    var name: String
    var goalAmount: Double?
    var createdAt: Date
    var uuid: UUID

    init(name: String, goalAmount: Double? = nil) {
        self.name = name
        self.goalAmount = goalAmount
        self.createdAt = Date()
        self.uuid = UUID()
    }

    func savedAmount(contributions: [Contribution], expenses: [Expense]) -> Double {
        let contributed = contributions
            .filter { $0.bucketUUID == uuid }
            .reduce(0) { $0 + $1.amount }
        let spent = expenses
            .filter { $0.bucketUUID == uuid }
            .reduce(0) { $0 + $1.amount }
        return contributed - spent
    }

    func goalProgress(contributions: [Contribution], expenses: [Expense]) -> Double {
        guard let goalAmount, goalAmount > 0 else { return 0 }
        let progress = savedAmount(contributions: contributions, expenses: expenses) / goalAmount
        return min(max(progress, 0), 1)
    }
}

@Model
final class Contribution {
    var amount: Double
    var date: Date
    var note: String
    var bucketUUID: UUID?

    init(amount: Double, date: Date = Date(), note: String = "", bucketUUID: UUID? = nil) {
        self.amount = amount
        self.date = date
        self.note = note
        self.bucketUUID = bucketUUID
    }
}

@Model
final class Expense {
    var title: String
    var amount: Double
    var date: Date
    var category: String
    var bucketUUID: UUID?

    init(title: String, amount: Double, date: Date = Date(), category: String = "Other", bucketUUID: UUID? = nil) {
        self.title = title
        self.amount = amount
        self.date = date
        self.category = category
        self.bucketUUID = bucketUUID
    }
}
