# Spend Summary Tracker

A well-crafted Flutter application presenting a beautiful, modern **Spend Summary** interface. Built utilizing standard cleanly structured MVVM design patterns equipped with robust state management.

## Features

- **Header Card:** Displays beautiful gradient visuals detailing the total spending this month alongside the percentage change vs last month.
- **Horizontal Category Scroll:** Smoothly scrollable categories like Food, Travel, etc. Complete with intuitive icons, distinct styling, and aggregated amounts.
- **Recent Transactions:** Vertical list showcasing 5-7 items with aesthetic spacing, color-indicated spending, and correctly formatted dates. 
- **Floating Action Button:** Elegant addition button pinned to the bottom right for simulating incoming interactions.
- **Responsive & Clean UI:** Incorporates sleek animations (like hover/tap responses through standard material widgets), glassmorphic nuances, and well-organized spacing.

## Architecture & Code

The app employs the **MVVM (Model-View-ViewModel)** architectural pattern.
- **`Provider`** handles state management dynamically.
- `intl` resolves human-readable date formats reliably.
- Data is entirely mocked. Run without internet or backend dependencies.

## Setup & Run
1. `flutter pub get`
2. `flutter run`

## AI Tools Note
*This project was developed primarily by leveraging `Claude / Gemini AI Agents` to efficiently output boilerplate models, views, and viewmodels rapidly while adhering exactly to standard Material 3 UI design patterns. A custom LLM Agent environment handled file creation, architectural enforcement, and refactoring on the fly.*
