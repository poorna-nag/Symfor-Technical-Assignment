# Symfor Calendar Application - Technical Assignment

## 🚀 Overview
This repository contains the completed Flutter Developer Technical Assignment for **Symfor**. The project involves fixing critical UI/UX issues, refactoring to a feature-based Clean Architecture with Bloc state management, and enhancing the overall product quality.

---

## 🛠️ Setup Instructions

### Prerequisites
- Flutter SDK (Latest Stable)
- Dart SDK
- Android Studio / VS Code / Xcode

### Installation
1.  **Clone the Repository**
    ```bash
    git clone [repository_url]
    cd symfor
    ```
2.  **Get Dependencies**
    ```bash
    flutter pub get
    ```
3.  **Run the Application**
    ```bash
    # For Android/iOS
    flutter run
    ```

---

## ✅ Explanation of Fixes

### 🔹 Issue 1: Inconsistent Font Size in Month View
**Problem:** Inconsistent date font sizes across the calendar.
**Fix:**
- Implemented `TableCalendar` with a strictly defined `CalendarStyle`.
- Applied uniform `GoogleFonts.inter` typography to `defaultTextStyle`, `weekendTextStyle`, and `todayTextStyle`.
- Ensured consistent alignment and spacing using built-in decoration properties.
- **File Refer:** [`calendar_screen.dart`](lib/features/calendar/presentation/screens/calendar_screen.dart) lines 104-123.

### 🔹 Issue 2: Event Name Visibility (Text Cut-Off)
**Problem:** Event names were getting cut off in the UI.
**Fix:**
- Implemented a **detailed event list** below the calendar for the selected day.
- Used `maxLines: 2` with `TextOverflow.ellipsis` for preview and ensured full visibility in the list layout.
- Added a `description` field to provide more context without cluttering the monthly grid.
- **File Refer:** [`calendar_screen.dart`](lib/features/calendar/presentation/screens/calendar_screen.dart) lines 183-195.

---

## 🏗️ Architecture & Tools
- **State Management:** Flutter Bloc (`flutter_bloc`)
- **Folder Structure:** Feature-driven (Clean Architecture inspired)
- **Local Data:** In-memory Repository Implementation
- **Styling:** Google Fonts (Outfit & Inter), Material 3
- **Logic Helper:** `uuid` for unique event IDs, `intl` for date formatting.

---

## 💡 Assumptions Made
- The core requirement was to maintain a **Bloc-based** architecture.
- For "Issue 2", I assumed a dedicated event list for the selected day provides a cleaner UX than trying to fit large text within small calendar date cells.
- The use of `TableCalendar` provides a robust, responsive foundation for a production-grade app.

---

## 📈 Analysis & Suggestions
A detailed study of the application, architecture review, and product growth suggestions are available in the [PROJECT_ANALYSIS.md](./PROJECT_ANALYSIS.md) file.
