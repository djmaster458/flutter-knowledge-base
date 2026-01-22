# Flutter Cheat Sheet

## 🎯 Quick Reference

### Basic Widget Pattern
```dart
class MyWidget extends StatelessWidget {
  const MyWidget({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text('Hello'),
    );
  }
}
```

### Stateful Widget Pattern
```dart
class MyWidget extends StatefulWidget {
  const MyWidget({super.key});
  
  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int _counter = 0;
  
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => setState(() => _counter++),
      child: Text('Count: $_counter'),
    );
  }
}
```

### Common Widgets

#### Text & Styling
```dart
Text('Hello', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
```

#### Buttons
```dart
ElevatedButton(onPressed: () {}, child: Text('Click'))
FilledButton(onPressed: () {}, child: Text('Click'))
OutlinedButton(onPressed: () {}, child: Text('Click'))
TextButton(onPressed: () {}, child: Text('Click'))
IconButton(icon: Icon(Icons.add), onPressed: () {})
```

#### Layout
```dart
Row(children: [...])  // Horizontal
Column(children: [...])  // Vertical
Stack(children: [...])  // Layered
Container(width: 100, height: 100, color: Colors.blue)
```

#### Lists
```dart
ListView.builder(
  itemCount: 10,
  itemBuilder: (context, index) => ListTile(title: Text('Item $index')),
)
```

### Dart Essentials

#### Variables
```dart
var name = 'Flutter';  // Type inference
String explicit = 'Dart';  // Explicit type
String? nullable;  // Can be null
late String initialized;  // Late initialization
final userId = '123';  // Runtime constant
const maxValue = 100;  // Compile-time constant
```

#### Collections
```dart
List<String> items = ['a', 'b', 'c'];
Set<int> unique = {1, 2, 3};
Map<String, int> scores = {'Alice': 95, 'Bob': 87};
```

#### Functions
```dart
String greet(String name) => 'Hello, $name!';

void printUser({required String name, int age = 0}) {
  print('$name, age $age');
}
```

#### Null Safety
```dart
String? nullable;
var value = nullable ?? 'default';  // Null coalescing
var length = nullable?.length;  // Null-aware access
nullable ??= 'set if null';  // Null-aware assignment
```

#### Async
```dart
Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 1));
  return 'Data';
}

void loadData() async {
  var data = await fetchData();
  print(data);
}
```

### GoRouter

#### Setup
```dart
final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => HomePage(),
    ),
    GoRoute(
      path: '/details/:id',
      builder: (context, state) => DetailsPage(id: state.pathParameters['id']!),
    ),
  ],
);

// In MaterialApp
MaterialApp.router(routerConfig: router)
```

#### Navigation
```dart
context.go('/path');  // Navigate to path
context.push('/path');  // Push on stack
context.pop();  // Go back
```

### Riverpod Basics

#### Provider Definition
```dart
final counterProvider = StateProvider<int>((ref) => 0);

final userServiceProvider = Provider<UserService>((ref) {
  return UserService();
});

final usersProvider = StateNotifierProvider<UsersNotifier, List<User>>((ref) {
  return UsersNotifier(ref.watch(userServiceProvider));
});
```

#### Using in Widget
```dart
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);
    
    return TextButton(
      onPressed: () => ref.read(counterProvider.notifier).state++,
      child: Text('Count: $count'),
    );
  }
}
```

### MVVM Pattern

#### Model
```dart
class User {
  final int id;
  final String name;
  
  User({required this.id, required this.name});
  
  factory User.fromJson(Map<String, dynamic> json) {
    return User(id: json['id'], name: json['name']);
  }
}
```

#### Service
```dart
class UserService {
  Future<List<User>> fetchUsers() async {
    final response = await http.get(Uri.parse('api/users'));
    final List data = json.decode(response.body);
    return data.map((json) => User.fromJson(json)).toList();
  }
}
```

#### ViewModel (Riverpod)
```dart
class UsersNotifier extends StateNotifier<List<User>> {
  final UserService _service;
  
  UsersNotifier(this._service) : super([]);
  
  Future<void> loadUsers() async {
    state = await _service.fetchUsers();
  }
}
```

#### View
```dart
class UsersPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final users = ref.watch(usersProvider);
    
    return ListView.builder(
      itemCount: users.length,
      itemBuilder: (context, index) => ListTile(
        title: Text(users[index].name),
      ),
    );
  }
}
```

### Common Patterns

#### Show Dialog
```dart
showDialog(
  context: context,
  builder: (context) => AlertDialog(
    title: Text('Title'),
    content: Text('Message'),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text('OK'),
      ),
    ],
  ),
);
```

#### Show SnackBar
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text('Message')),
);
```

#### Text Input
```dart
final controller = TextEditingController();

TextField(
  controller: controller,
  decoration: InputDecoration(
    labelText: 'Enter text',
    border: OutlineInputBorder(),
  ),
)

// Get value: controller.text
// Dispose: controller.dispose()
```

### Material Design 3

#### Theme Setup
```dart
MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
    useMaterial3: true,
  ),
)
```

#### Access Theme Colors
```dart
Theme.of(context).colorScheme.primary
Theme.of(context).colorScheme.secondary
Theme.of(context).textTheme.bodyLarge
```

## 🚀 Commands

```bash
flutter create my_app           # Create new app
flutter pub get                 # Install dependencies
flutter pub add package_name    # Add package
flutter run                     # Run app
flutter build apk               # Build Android APK
flutter build ios               # Build iOS
flutter test                    # Run tests
flutter analyze                 # Analyze code
flutter doctor                  # Check setup
```

## 📦 Common Packages

```yaml
dependencies:
  # State Management
  flutter_riverpod: ^2.4.0
  provider: ^6.1.0
  
  # Routing
  go_router: ^14.0.0
  
  # HTTP
  http: ^1.1.0
  dio: ^5.4.0
  
  # Local Storage
  shared_preferences: ^2.2.0
  hive: ^2.2.3
  sqflite: ^2.3.0
  
  # Firebase
  firebase_core: ^2.24.0
  firebase_auth: ^4.15.0
  cloud_firestore: ^4.13.0
  
  # UI
  google_fonts: ^6.1.0
  flutter_svg: ^2.0.0
```
