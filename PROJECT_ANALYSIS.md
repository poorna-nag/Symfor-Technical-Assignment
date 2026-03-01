# Symfor Calendar Application - Technical Assignment Study & Analysis

## A. Codebase Review

### 📁 Folder Structure Reference
The project follows a **Feature-based architecture**, as requested in the assignment guidelines.

```text
lib/
├── core/                   # Shared theme, utilities, and core application logic.
├── features/               # Contains all business-specific features.
│   └── calendar/           # The specialized calendar feature module.
│       ├── data/           # Data layer (models, repositories).
│       │   ├── models/     # Event model definition and data mapping.
│       │   └── repositories/ # Repository abstracts and implementations.
│       └── presentation/   # UI layer (bloc, screens, widgets).
│           ├── bloc/       # State management (events, state, bloc logic).
│           └── screens/    # Feature-specific screens.
└── main.dart               # App entry point and global dependency injection.
```

### 🧠 State Management Approach
The application uses **Flutter Bloc** for state management.
- **`LoadEvents`**: Triggered at initialization to fetch and populate events.
- **`AddEvent`**: Handles adding new calendar entries.
- **`DeleteEvent`**: Manages event removal.
This provides a **unidirectional data flow**, making the application much easier to test and debug than traditional `setState` managed components.

### 💪 Architecture Strengths & Weaknesses
| **Strengths** | **Weaknesses (Opportunities)** |
| :--- | :--- |
| **Separation of Concerns:** Clear boundaries between data and UI. | **Complexity:** For very small features, Bloc might feel verbose. |
| **Ease of Testing:** The Repository pattern allows for effortless mocking. | **Scalability:** Requires careful management as the number of features grows. |
| **Consistent State:** Bloc ensures the UI state is always predictable. | **Boilerplate:** Standard Bloc implementation involves multiple files. |

### 🚀 Suggestions for Improvement
- **Local Storage:** Integrate `Hive` or `Isar` for persistent event data.
- **Dependency Injection:** Use `get_it` or `riverpod` (for DI) to decouple Repository and Bloc creation more efficiently.
- **Error Handling:** Implement a custom `AppError` class to provide more granular user feedback during failures.

---

## B. UI/UX Review

### 🔍 UI Inconsistencies & Fixes
1. **Font Sizes:** Initially reported as inconsistent. I normalized the entire month view to use **Inter** at a consistent 15pt size for standard dates and bold for the current day.
2. **Event Visibility:** Resolved by introducing a **dedicated detail list per selected day**, ensuring that even very long event titles (common in "All Hands" or "Technical Round" events) remain fully legible without cluttering the month view.

### 📶 Responsiveness & Scalability
- **Responsive Layout:** The calendar uses `TableCalendar` which automatically recalculates cell sizes based on screen dimensions.
- **Scalability:** The architecture is built to support hundreds of events without performance degradation, provided pagination or filtering is implemented in the repository level as the app grows.

---

## C. Product Improvement Suggestions

### 🔹 Increase User Engagement
- **Push Notifications:** Alert users 15-30 minutes before an event starts.
- **Recurring Events:** Save users time by allowing them to create "weekly syncs" or "daily standups" effortlessly.
- **Smart Calendar Sync:** One-tap integration with Google Calendar and Outlook API for a unified workflow.

### 🔹 Enhance Professional Aesthetic
- **Refined Animations:** Use `AnimatedList` for event deletion and `Hero` animations for event details.
- **Dark Mode Support:** A sleek, high-contrast dark theme for professional productivity.
- **Micro-interactions:** Subtle haptic feedback and hover effects for a premium "Apple-like" or "Google Workspace-like" feel.
- **Onboarding Experience:** A smooth 3-step walkthrough explaining the feature-rich calendar view to new hires.
