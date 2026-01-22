# Flutter Knowledge Base 🚀

A comprehensive Flutter demonstration repository designed for teaching Flutter fundamentals, routing, and MVVM architecture in a concise 1-hour class.

## 📚 What's Included

This repository covers:

1. **Basic Widgets** - Essential Flutter widgets with interactive examples
2. **Dart Fundamentals** - Core Dart language concepts with live demos
3. **Routing & Navigation** - GoRouter with bottom navigation bar
4. **MVVM Architecture** - Two implementations:
   - Modern approach with **Riverpod** (advanced state management)
   - Simple approach with **setState** (built-in state management)

## 🏗️ Project Structure

```
lib/
├── main.dart                           # App entry point with Riverpod setup
├── router/
│   └── app_router.dart                 # GoRouter configuration
├── widgets/
│   └── navigation_shell.dart           # Bottom navigation bar
├── views/
│   ├── widgets_demo_page.dart          # Basic widgets demonstration
│   ├── dart_basics_page.dart           # Dart fundamentals with examples
│   ├── mvvm_riverpod_page.dart         # MVVM + Riverpod
│   └── mvvm_setstate_page.dart         # MVVM + setState
├── models/
│   └── user.dart                       # Data models
├── services/
│   └── user_service.dart               # API/business logic layer
└── viewmodels/
    └── users_viewmodel.dart            # Riverpod ViewModel
```

## 🎯 Teaching Guide (1 Hour Session)

### Part 1: Fundamentals (20 minutes)

#### 1. **Widgets Demo** (10 min)
Navigate to the "Widgets" tab to explore:
- Text widgets and styling
- Buttons (Elevated, Filled, Outlined, Text, Icon)
- Interactive widgets (Counter, Checkbox, Slider)
- Layout widgets (Row, Column)
- Container with decoration
- ListView for scrollable content
- Images and icons

**Key Concepts:**
- Everything is a widget
- Stateless vs Stateful widgets
- `setState()` for rebuilding UI
- Widget composition

#### 2. **Dart Basics** (10 min)
Navigate to "Dart Basics" to cover:
- Variables & types (var, String, int, double, bool)
- Null safety (`?`, `??`, `!`)
- Collections (List, Set, Map)
- Functions (arrow functions, optional/named parameters)
- Classes & objects
- Control flow (if/else, for, while, switch)
- Async programming (Future, async/await, Stream)

**Interactive Demos:**
- Live examples show actual Dart code execution
- Demonstrates type inference and null safety

### Part 2: Routing (10 minutes)

#### 3. **GoRouter Setup**
Examine [`lib/router/app_router.dart`](lib/router/app_router.dart):
```dart
final appRouter = GoRouter(
  initialLocation: '/widgets',
  routes: [
    ShellRoute(  // Persistent bottom nav
      builder: (context, state, child) => NavigationShell(child: child),
      routes: [
        GoRoute(path: '/widgets', ...),
        GoRoute(path: '/dart-basics', ...),
        // More routes...
      ],
    ),
  ],
);
```

**Key Concepts:**
- Declarative routing
- `ShellRoute` for persistent UI (bottom nav)
- `GoRoute` for individual pages
- `context.go()` for navigation
- No page transitions with `NoTransitionPage`

### Part 3: MVVM Architecture (30 minutes)

#### 4. **MVVM with Riverpod** (15 min)
Navigate to "MVVM+Riverpod" tab:

**Architecture Overview:**
```
┌─────────────────────────────────────────┐
│  VIEW (mvvm_riverpod_page.dart)         │
│  - UI components                         │
│  - Watches state with ref.watch()        │
│  - Calls ViewModel methods               │
└──────────────┬──────────────────────────┘
               │
┌──────────────▼──────────────────────────┐
│  VIEWMODEL (users_viewmodel.dart)       │
│  - StateNotifier<UsersState>            │
│  - Business logic                        │
│  - State management                      │
└──────────────┬──────────────────────────┘
               │
┌──────────────▼──────────────────────────┐
│  SERVICE (user_service.dart)             │
│  - API calls                             │
│  - Data fetching                         │
└──────────────┬──────────────────────────┘
               │
┌──────────────▼──────────────────────────┐
│  MODEL (user.dart)                       │
│  - Data structures (User, UsersState)    │
│  - fromJson methods                      │
└─────────────────────────────────────────┘
```

**Benefits of Riverpod:**
- ✅ Compile-time safety
- ✅ No `BuildContext` required
- ✅ Easy dependency injection
- ✅ Automatic disposal
- ✅ Excellent for testing

**Live Demo:**
1. Click "Load from API" to fetch real users from JSONPlaceholder
2. Add new users with the form
3. Delete users
4. Observe how state updates automatically

#### 5. **MVVM with setState** (15 min)
Navigate to "MVVM+State" tab:

**Simpler Architecture:**
```
┌─────────────────────────────────────────┐
│  VIEW (mvvm_setstate_page.dart)         │
│  - UI components                         │
│  - Calls ViewModel methods               │
│  - Uses setState() to rebuild            │
└──────────────┬──────────────────────────┘
               │
┌──────────────▼──────────────────────────┐
│  VIEWMODEL (TaskViewModel)               │
│  - Task management logic                 │
│  - Callback to notify View               │
│  - No external dependencies              │
└──────────────┬──────────────────────────┘
               │
┌──────────────▼──────────────────────────┐
│  MODEL (Task)                            │
│  - Simple data class                     │
│  - copyWith for immutability             │
└─────────────────────────────────────────┘
```

**When to Use setState:**
- ✅ Small to medium apps
- ✅ Simple state needs
- ✅ No complex dependencies
- ✅ Quick prototyping

**Live Demo:**
1. Add tasks using the form
2. Toggle task completion
3. View stats (total, completed, pending)
4. Clear completed tasks

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0.0 or higher
- Dart 3.0.0 or higher

### Installation

1. **Clone the repository:**
   ```bash
   git clone <your-repo-url>
   cd flutter-knowledge-base
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

## 📦 Dependencies

```yaml
dependencies:
  flutter_riverpod: ^2.4.0    # Advanced state management
  go_router: ^14.0.0          # Declarative routing
  http: ^1.1.0                # HTTP client for API calls
```

## 🎓 Key Takeaways

### 1. **Flutter Basics**
- Widget tree composition
- Stateless vs Stateful widgets
- Material Design components
- Layout principles (Row, Column, Container)

### 2. **Dart Language**
- Strong typing with null safety
- Async programming (Future, async/await)
- Collections and functional programming
- Object-oriented features

### 3. **Navigation**
- GoRouter for declarative routing
- ShellRoute for persistent navigation
- Type-safe navigation
- Deep linking support

### 4. **Architecture Patterns**

**MVVM Benefits:**
- Separation of concerns
- Testability
- Maintainability
- Reusability

**State Management Options:**
- **Riverpod**: Best for larger apps, complex state, team projects
- **setState**: Best for smaller apps, simple state, learning

## 🔗 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [GoRouter Package](https://pub.dev/packages/go_router)
- [Riverpod Documentation](https://riverpod.dev)
- [Material Design 3](https://m3.material.io/)

## 💡 Next Steps

After this class, explore:
1. **Animations** - Implicit and explicit animations
2. **Forms & Validation** - Form widgets and validators
3. **Local Storage** - SharedPreferences, SQLite, Hive
4. **Firebase Integration** - Authentication, Firestore, Storage
5. **Testing** - Unit tests, widget tests, integration tests
6. **Platform Channels** - Native code integration

## 📝 License

This project is for educational purposes.

---

**Happy Learning! 🎉**

For questions or improvements, feel free to open an issue or submit a pull request.
