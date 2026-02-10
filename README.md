# 💎 Prism — Financial Intelligence
**A modern personal finance tracker built with SwiftUI and SwiftData.**

Prism isn't just a ledger; it's a data visualization tool designed to "refract" complex spending habits into clear, actionable insights. This project demonstrates advanced use of **Swift Charts**, **SwiftData persistence**, and **Modular Architecture**.

---

## 🚀 Key Features
* **Dynamic Financial Spectrum:** Real-time data visualization using `Swift Charts`.
* **Native Persistence:** Leveraging `SwiftData` for high-performance, on-device storage.
* **Intelligent Insights:** Automatic categorization logic to visualize spending distribution via Donut charts.
* **Adaptive Design:** Native support for **Dark Mode** and **Dynamic Type** using a custom design system.
* **Privacy-First:** Zero third-party tracking; all financial data stays on the user's device.

---

## 🛠 Tech Stack
* **Language:** Swift 6.0 / SwiftUI
* **Data:** SwiftData (persistent storage)
* **Graphics:** Swift Charts
* **Architecture:** Clean Architecture with Feature-based grouping

---

## 📂 Project Structure
Organized by feature to ensure scalability and readability:

```text
Prism/
├── App/                # App Lifecycle (MainTabView)
├── Models/             # SwiftData @Models (Transaction)
├── Views/
│   ├── Dashboard/      # Main feed & Bar Charts
│   ├── Insights/       # Category aggregation & Sector Charts
│   ├── Settings/       # User Preferences & AppStorage
│   └── Forms/          # Entry logic & Validation
├── Components/         # Reusable UI (TransactionRow, CustomButtons)
└── Utilities/          # Extensions (Color Palette, PreviewData)
