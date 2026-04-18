# CA2 - Task Manager App 📱

A Flutter mobile application to manage **Tasks**, **Schedule**, and **Notes** — built for CA2 assignment.

---

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry point + BottomNavigationBar shell
├── models/
│   ├── task_model.dart          # Task data model (serializable)
│   ├── note_model.dart          # Note data model (serializable)
│   └── app_state.dart           # ChangeNotifier state management
└── screens/
    ├── tasks_screen.dart        # Tasks ListView with add/complete/delete
    ├── schedule_screen.dart     # Schedule with TabBar (Today | Upcoming)
    └── notes_screen.dart        # Notes GridView with color tags
```

---

## ✅ Features Implemented

### 🔻 BottomNavigationBar
- Custom animated bottom nav with 3 tabs: **Tasks | Schedule | Notes**
- Active indicator with color highlight and icon switch animation

### 📋 Tasks Screen (ListView)
- Displays all tasks in a scrollable `ListView`
- **Add Task** via a modal bottom sheet form containing:
  - Title field (required validation)
  - Description field (optional)
  - `DatePicker` — choose task date
  - `TimePicker` — choose task time
- **Mark Complete** — tap the circle button to toggle completion (strikethrough + checkmark)
- **Delete Task** — swipe left to delete OR tap the delete icon
- Shows "done/total" counter in the app bar

### 🗓️ Schedule Screen (TabBar)
- `DefaultTabController` with a pill-style `TabBar`
- **Today Tab** — lists only tasks scheduled for today, sorted by time
- **Upcoming Tab** — lists future tasks grouped by date (highlights "Tomorrow")

### 📝 Notes Screen (GridView)
- Displays notes in a 2-column `GridView`
- **Add Note** via modal bottom sheet with title, content, and 6-color picker
- **Edit Note** — tap a card to open edit sheet
- **Delete Note** — tap the trash icon on the card
- Notes styled with distinct pastel backgrounds per color

---

## 📦 Packages Used

| Package | Purpose |
|---|---|
| `provider` | State management (ChangeNotifier) |
| `shared_preferences` | Local data persistence |
| `intl` | Date & time formatting |
| `uuid` | Unique ID generation |

---

## 🚀 How to Run

```bash
# 1. Install dependencies
flutter pub get

# 2. Run on connected device or emulator
flutter run
```

**Requirements:** Flutter SDK ≥ 3.0.0, Dart ≥ 3.0.0

---

## 🎨 Design Highlights

- Color theme: Indigo `#6C63FF` primary with soft backgrounds
- Smooth animations on checkbox toggles and nav transitions
- Swipe-to-delete with red dismiss background on task cards
- Responsive grid layout for notes with color-coded cards
- Material 3 design with rounded cards and subtle shadows
