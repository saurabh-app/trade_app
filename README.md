# trade_app

# 📈 Watchlist Trading App (Flutter + BLoC)

A Flutter-based trading watchlist application that replicates a real-world stock trading UI, with **drag-and-drop reordering**, **clean architecture**, and **BLoC state management**.

---

# 🚀 What You Will Build

This application includes two main screens:

### 🔹 Watchlist Screen

* Displays list of stocks
* Shows:<img width="628" height="923" alt="image" src="https://github.com/user-attachments/assets/2b39a26f-0d63-4eaa-826d-4a7f98eb6f27" />
 <img width="625" height="925" alt="image" src="https://github.com/user-attachments/assets/31b78e56-1415-480c-923f-32ea063d02e8" />


  * Stock name
  * Exchange (NSE EQ, FNO, IDX)
  * Price
  * Price change & percentage
* Market summary header (SENSEX / NIFTY)
* Watchlist tabs (Watchlist 1, 5, 6)
* “Sort by” button to edit list

---

### 🔹 Edit Watchlist Screen

* Drag & reorder stocks
* Delete stocks from list
* Save watchlist
* Clean trading-style UI


---

# 🧠 Architecture

This project follows **BLoC (Business Logic Component)** pattern.

### Why BLoC?

* Separation of concerns
* Scalable architecture
* Testable business logic
* Reactive UI updates

---

# 🧱 Project Structure

```bash
lib/
│
├── core/
│   ├── theme/
│   │   └── app_theme.dart
│   └── utils/
│       └── extensions.dart
│
├── data/
│   ├── models/
│   │   └── stock_model.dart
│   └── datasources/
│       └── local/
│           └── watchlist_data.dart
│
├── presentation/
│   ├── bloc/
│   │   ├── watchlist_bloc.dart
│   │   ├── watchlist_event.dart
│   │   └── watchlist_state.dart
│   │
│   ├── screens/
│   │   ├── watchlist_screen.dart
│   │   └── edit_watchlist_screen.dart
│   │
│   └── widgets/
│       ├── stock_item.dart
│       └── reorder_item.dart
│
└── main.dart
```

---

# ⚙️ Features

✅ Clean UI (Trading App Inspired)
✅ Drag & Drop Reordering
✅ Delete Items
✅ State Management using BLoC
✅ Type-safe Models (Equatable)
✅ Reusable Widgets
✅ Responsive Layout
✅ Scalable Folder Structure

---

# 📦 Dependencies

```yaml
flutter_bloc: ^8.1.3
equatable: ^2.0.5
```

---

# 🔄 State Management Flow

### Events

* `LoadWatchlist`
* `ReorderStocks`
* `DeleteStock`

### State

* `WatchlistState`

  * Holds `List<Stock>`

### Flow

```text
UI → Event → Bloc → State → UI Update
```

---

# 📊 Data Model

```dart
class Stock {
  final String symbol;
  final String exchange;
  final double price;
  final double change;
  final double percentage;
}
```

---

# 🔁 Reordering Logic

```dart
final list = [...state.stocks];

int newIndex = event.newIndex;
if (newIndex > event.oldIndex) newIndex--;

final item = list.removeAt(event.oldIndex);
list.insert(newIndex, item);

emit(WatchlistState(list));
```

---

# 🎨 UI Highlights

* Minimal trading UI
* Green → Profit
* Red → Loss
* Clean spacing & typography
* Divider-based layout
* Drag handle for reorder

---

# 📱 Navigation Flow

```text
Watchlist Screen
        ↓
Tap "Sort by"
        ↓
Edit Watchlist Screen
        ↓
Reorder / Delete
        ↓
Back → Updated UI
```

---

# 🧪 How to Run

```bash
flutter pub get
flutter run
```

---

# 💡 Key Decisions

### 🔹 Why Spread Operator (`[...]`)?

* Ensures immutability
* Prevents unintended state mutation
* Type-safe

---

### 🔹 Why `BlocProvider.value`?

* Reuses same BLoC instance across screens
* Keeps state consistent

---

# 🚀 Future Enhancements

* 🔥 Real-time stock updates (Socket.IO)
* 💾 Persist watchlist (Hive / SharedPreferences)
* 🔍 Search & filter stocks
* 🎯 Animations for reorder
* 🌙 Dark mode support

---

# 🏆 Assignment Focus Coverage

| Requirement         | Status |
| ------------------- | ------ |
| UI/UX Quality       | ✅      |
| Responsiveness      | ✅      |
| Code Quality        | ✅      |
| Code Reusability    | ✅      |
| Type Safety         | ✅      |
| BLoC Implementation | ✅      |
| Project Structure   | ✅      |

---

# 👨‍💻 Author

**Saurabh Kumar Yadav**
Senior Mobile Application Developer (Flutter | Android | React)

---

# ⭐ Conclusion

This project demonstrates:

* Strong understanding of Flutter UI
* Proper BLoC architecture usage
* Clean and scalable coding practices
* Real-world trading app UI implementation

---

