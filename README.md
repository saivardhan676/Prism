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

## 📸 Screenshots

| Flow (Home) | Insights | Settings |
| :--- | :--- | :--- |
| ![Home] <img width="300" height="600" alt="image" src="https://github.com/user-attachments/assets/0aece902-e4bc-461e-b5f9-63d93fa09179" /> <img width="300" height="600" alt="Simulator Screenshot - iPhone 17 Pro - 2026-02-11 at 02 51 30" src="https://github.com/user-attachments/assets/78e3201f-9393-45c8-be62-e82a66150874" /> | ![Insights] <img width="300" height="600" alt="Simulator Screenshot - iPhone 17 Pro - 2026-02-11 at 02 27 08" src="https://github.com/user-attachments/assets/3ee0f897-d8bb-4ad1-93f9-ca6f4bba5153" /> <img width="300" height="600" alt="Simulator Screenshot - iPhone 17 Pro - 2026-02-11 at 02 51 30" src="https://github.com/user-attachments/assets/aa82ad9f-9cef-4f48-adbe-8d84b6c867b8" /> | ![Settings] <img width="300" height="600" alt="Simulator Screenshot - iPhone 17 Pro - 2026-02-11 at 02 54 56" src="https://github.com/user-attachments/assets/ed0a6b9e-0ab1-4f9d-8478-9981eaf0fed3" /> <img width="300" height="600" alt="Simulator Screenshot - iPhone 17 Pro - 2026-02-11 at 02 55 19" src="https://github.com/user-attachments/assets/5897483f-1b28-4140-858f-4f67661d442f" />|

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


