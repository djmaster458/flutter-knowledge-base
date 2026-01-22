# Quick Reference Guide

## 🎓 Class Flow (60 minutes)

### Minutes 0-5: Introduction
- Open the app
- Show the bottom navigation
- Explain the project structure

### Minutes 5-15: Widgets Demo (10 min)
**Tab: "Widgets"**

Key points to demonstrate:
- Text widgets with styling
- All button types (Elevated, Filled, Outlined, Text, Icon)
- Interactive elements (Counter, Checkbox, Slider)
- Layouts (Row, Column)
- Container with BoxDecoration
- ListView for scrollable content
- FloatingActionButton

**Code to highlight:**
```dart
// Stateful widget pattern
class _WidgetsDemoPageState extends State<WidgetsDemoPage> {
  int _counter = 0;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ...,
    );
  }
}

// setState triggers rebuild
setState(() => _counter++);
```

### Minutes 15-25: Dart Basics (10 min)
**Tab: "Dart Basics"**

Cover these sections:
1. **Variables & Types** - var, String, int, double, bool, null safety
2. **Collections** - List, Set, Map (show live demo)
3. **Functions** - Basic, arrow functions, optional params
4. **Classes** - Constructor, methods, getters
5. **Null Safety** - `?`, `??`, `!` operators
6. **Async** - Future, async/await (show the interactive button)

**Key demonstrations:**
- Click "Load Async Data" button to show Future in action
- Point out the live demos showing actual code execution

### Minutes 25-35: Routing with GoRouter (10 min)

**Files to show:**
1. [`lib/main.dart`](lib/main.dart) - MaterialApp.router setup
2. [`lib/router/app_router.dart`](lib/router/app_router.dart) - Route configuration
3. [`lib/widgets/navigation_shell.dart`](lib/widgets/navigation_shell.dart) - Bottom nav

**Key concepts:**
```dart
// Declarative routing
final appRouter = GoRouter(
  routes: [
    ShellRoute(  // Persistent bottom nav
      builder: (context, state, child) => NavigationShell(child: child),
      routes: [...],
    ),
  ],
);

// Navigation
context.go('/widgets');
```

**Why GoRouter?**
- Declarative (vs imperative Navigator 1.0)
- Type-safe
- Deep linking support
- URL-based navigation
- Better for web

### Minutes 35-50: MVVM Architecture (15 min)

#### Part A: MVVM + Riverpod (7 min)
**Tab: "MVVM+Riverpod"**

**Files to show:**
1. [`lib/models/user.dart`](lib/models/user.dart) - Data model
2. [`lib/services/user_service.dart`](lib/services/user_service.dart) - API layer
3. [`lib/viewmodels/users_viewmodel.dart`](lib/viewmodels/users_viewmodel.dart) - Business logic
4. [`lib/views/mvvm_riverpod_page.dart`](lib/views/mvvm_riverpod_page.dart) - UI layer

**Live Demo:**
1. Click "Load from API" - fetches real users from JSONPlaceholder
2. Add a new user with the form
3. Delete a user
4. Click info icon to show architecture diagram

**Key code patterns:**
```dart
// Provider definition
final usersViewModelProvider = 
    StateNotifierProvider<UsersViewModel, UsersState>((ref) {
  return UsersViewModel(ref.watch(userServiceProvider));
});

// In the View
final usersState = ref.watch(usersViewModelProvider);
final viewModel = ref.read(usersViewModelProvider.notifier);

// Call ViewModel methods
viewModel.loadUsers();
viewModel.addUser(name, email);
```

**Benefits:**
- Compile-time safety
- No BuildContext needed
- Easy testing
- Automatic disposal

#### Part B: MVVM + setState (8 min)
**Tab: "MVVM+State"**

**File to show:**
- [`lib/views/mvvm_setstate_page.dart`](lib/views/mvvm_setstate_page.dart) - All-in-one

**Live Demo:**
1. Add several tasks
2. Toggle some as completed
3. Show stats updating
4. Clear completed tasks

**Key code patterns:**
```dart
// ViewModel with callback
class TaskViewModel {
  final VoidCallback onStateChanged;
  
  void addTask(String title) {
    _tasks.add(task);
    _notifyChange();  // Triggers setState in View
  }
}

// In the View
_viewModel = TaskViewModel(
  onStateChanged: () => setState(() {}),
);
```

**When to use:**
- Small to medium apps
- Simple state needs
- No external dependencies
- Learning/prototyping

### Minutes 50-60: Q&A and Wrap-up (10 min)

**Discussion topics:**
- When to use Riverpod vs setState?
- How to structure larger apps?
- What to learn next?

**Next steps to suggest:**
1. Build a complete app
2. Add Firebase integration
3. Learn animations
4. Explore testing
5. Try platform channels

## 🎯 Teaching Tips

### Do's:
- ✅ Run the app live (not just show code)
- ✅ Demonstrate interactive features
- ✅ Compare Riverpod vs setState approaches
- ✅ Show actual API calls working
- ✅ Emphasize separation of concerns

### Don'ts:
- ❌ Don't spend too long on Dart syntax
- ❌ Don't get stuck on edge cases
- ❌ Don't go too deep into Riverpod internals
- ❌ Don't skip the live demos

## 📱 Demo Checklist

Before class:
- [ ] Run `flutter pub get`
- [ ] Test app on emulator/device
- [ ] Check internet connection (for API calls)
- [ ] Have VS Code open with project
- [ ] Have README.md ready to show

During class:
- [ ] Show widgets tab first
- [ ] Click buttons, interact with sliders
- [ ] Run Dart async demo
- [ ] Navigate between tabs
- [ ] Load users from API
- [ ] Add and delete tasks

## 🚀 Common Questions & Answers

**Q: When should I use Riverpod?**
A: For medium to large apps, when you need dependency injection, or when working in a team.

**Q: Is MVVM required in Flutter?**
A: No, but it helps with testability and separation of concerns in larger apps.

**Q: What about BLoC?**
A: BLoC is another popular pattern. Riverpod is simpler and more flexible.

**Q: Should I always use GoRouter?**
A: For new apps, yes. It's more powerful than Navigator 1.0 and works well with web.

**Q: What's the difference between StatelessWidget and StatefulWidget?**
A: Stateless doesn't change, Stateful can rebuild with setState().

## 📊 Architecture Comparison

| Feature | setState | Riverpod |
|---------|----------|----------|
| Complexity | Low | Medium |
| Boilerplate | Minimal | Moderate |
| Testing | Harder | Easier |
| Dependencies | None | flutter_riverpod |
| Best For | Small apps | Medium-large apps |
| Learning Curve | Easy | Moderate |
| Performance | Good | Excellent |

## 🎨 Material Design 3 Highlights

Point out these M3 features in the app:
- ColorScheme.fromSeed() - dynamic color
- NavigationBar (bottom nav)
- Filled buttons
- Cards with elevation
- useMaterial3: true

## 📚 Resources to Share

- Flutter.dev - Official docs
- pub.dev - Package repository
- Riverpod.dev - State management
- GoRouter docs
- Material Design 3 guidelines
- JSONPlaceholder - Free API for testing
