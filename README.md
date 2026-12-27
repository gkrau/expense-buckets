# Expense Buckets

An iPhone app to track your expenses and save money in **buckets** — separate envelopes where you set money aside for future costs, such as rent each semester.

Built with native iOS (Swift + SwiftUI), with all data stored on the device.

## Features

- **Expenses**: record what you spend, with a title, amount, date, and category. Optionally pay an expense directly from a bucket.
- **Buckets**: create savings buckets (e.g. "Rent", "Tuition") with an optional goal amount.
- **Contributions**: add money to a bucket whenever you want to save.
- **Balances**: each bucket shows its current saved amount and progress toward its goal.
- **On-device storage**: your data never leaves your phone (SwiftData / local database).

## Requirements

- Xcode 15 or later
- iOS 17 or later

## Running the app

1. Open `ExpenseBuckets.xcodeproj` in Xcode.
2. Select your team in **Signing & Capabilities** (or let Xcode manage signing).
3. Choose a simulator or your iPhone and press Run.
