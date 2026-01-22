import 'package:flutter/material.dart';

/// Demonstrates Dart fundamentals with interactive examples
class DartBasicsPage extends StatelessWidget {
  const DartBasicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dart Basics'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('1. Variables & Types'),
            _buildCodeCard('''
// Type inference
var name = 'Flutter';
var version = 3.0;

// Explicit types
String framework = 'Flutter';
int year = 2024;
double pi = 3.14159;
bool isAwesome = true;

// Null safety
String? nullableString;  // Can be null
String nonNullString = 'Never null';

// Late initialization
late String description;
description = 'Initialized later';

// Final & Const
final userId = '123';  // Runtime constant
const maxUsers = 100;  // Compile-time constant
'''),
            _buildOutput('Examples:',
                'name = "Flutter", version = 3.0, isAwesome = true'),
            const Divider(height: 32),

            _buildSectionTitle('2. Collections'),
            _buildCodeCard('''
// Lists
List<String> fruits = ['Apple', 'Banana', 'Orange'];
fruits.add('Mango');
var first = fruits[0];
var length = fruits.length;

// Sets (unique values)
Set<int> numbers = {1, 2, 3, 3};  // {1, 2, 3}

// Maps (key-value pairs)
Map<String, int> scores = {
  'Alice': 95,
  'Bob': 87,
  'Charlie': 92,
};
var aliceScore = scores['Alice'];
'''),
            _DartListDemo(),
            const Divider(height: 32),

            _buildSectionTitle('3. Functions'),
            _buildCodeCard('''
// Basic function
String greet(String name) {
  return 'Hello, \$name!';
}

// Arrow function (shorthand)
int add(int a, int b) => a + b;

// Optional parameters
String introduce(String name, [int? age]) {
  if (age != null) {
    return '\$name, age \$age';
  }
  return name;
}

// Named parameters
void printUser({
  required String name,
  int age = 0,
}) {
  print('Name: \$name, Age: \$age');
}

// Higher-order functions
List<int> doubleList(List<int> nums) {
  return nums.map((n) => n * 2).toList();
}
'''),
            _DartFunctionDemo(),
            const Divider(height: 32),

            _buildSectionTitle('4. Classes & Objects'),
            _buildCodeCard('''
// Basic class
class Person {
  String name;
  int age;
  
  // Constructor
  Person(this.name, this.age);
  
  // Named constructor
  Person.guest() : name = 'Guest', age = 0;
  
  // Method
  String introduce() {
    return 'I am \$name, \$age years old';
  }
}

// Usage
var person = Person('Alice', 25);
var guest = Person.guest();

// Getters & Setters
class Rectangle {
  double width;
  double height;
  
  Rectangle(this.width, this.height);
  
  double get area => width * height;
  
  set size(double value) {
    width = value;
    height = value;
  }
}
'''),
            _DartClassDemo(),
            const Divider(height: 32),

            _buildSectionTitle('5. Control Flow'),
            _buildCodeCard('''
// If-Else
if (score >= 90) {
  grade = 'A';
} else if (score >= 80) {
  grade = 'B';
} else {
  grade = 'C';
}

// Ternary operator
var result = score >= 60 ? 'Pass' : 'Fail';

// Switch
switch (status) {
  case 'active':
    print('User is active');
    break;
  case 'inactive':
    print('User is inactive');
    break;
  default:
    print('Unknown status');
}

// For loops
for (var i = 0; i < 5; i++) {
  print(i);
}

for (var fruit in fruits) {
  print(fruit);
}

// While
while (count < 10) {
  count++;
}
'''),
            const Divider(height: 32),

            _buildSectionTitle('6. Null Safety'),
            _buildCodeCard('''
// Null-aware operators
String? name;
var displayName = name ?? 'Anonymous';  // ?? null coalescing

// Null-aware assignment
name ??= 'Default';  // Assign only if null

// Null-aware access
var length = name?.length;  // null if name is null

// Null assertion (use carefully!)
var definiteLength = name!.length;  // Throws if null
'''),
            _DartNullSafetyDemo(),
            const Divider(height: 32),

            _buildSectionTitle('7. Asynchronous Programming'),
            _buildCodeCard('''
// Future - represents a value available in the future
Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 2));
  return 'Data loaded!';
}

// Async/Await
Future<void> loadUser() async {
  try {
    var data = await fetchData();
    print(data);
  } catch (e) {
    print('Error: \$e');
  }
}

// Stream - sequence of asynchronous events
Stream<int> countStream() async* {
  for (var i = 1; i <= 5; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i;
  }
}

// Listen to stream
countStream().listen((count) {
  print(count);
});
'''),
            _DartAsyncDemo(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.deepPurple,
        ),
      ),
    );
  }

  Widget _buildCodeCard(String code) {
    return Card(
      color: Colors.grey[100],
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(
          code,
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildOutput(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.green[50],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.green),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(value),
          ],
        ),
      ),
    );
  }
}

// Interactive List Demo
class _DartListDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final fruits = ['Apple', 'Banana', 'Orange', 'Mango'];
    final doubled = [1, 2, 3, 4, 5].map((n) => n * 2).toList();

    return Card(
      color: Colors.blue[50],
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Live Demo:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Fruits list: ${fruits.join(', ')}'),
            Text('Length: ${fruits.length}'),
            Text('First: ${fruits.first}, Last: ${fruits.last}'),
            Text('Doubled [1,2,3,4,5]: $doubled'),
          ],
        ),
      ),
    );
  }
}

// Interactive Function Demo
class _DartFunctionDemo extends StatelessWidget {
  String greet(String name) => 'Hello, $name!';
  int add(int a, int b) => a + b;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blue[50],
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Live Demo:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('greet("Flutter"): ${greet("Flutter")}'),
            Text('add(5, 3): ${add(5, 3)}'),
          ],
        ),
      ),
    );
  }
}

// Interactive Class Demo
class _DartClassDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final person = Person('Alice', 25);
    final guest = Person.guest();

    return Card(
      color: Colors.blue[50],
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Live Demo:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('person.introduce(): ${person.introduce()}'),
            Text('guest.introduce(): ${guest.introduce()}'),
          ],
        ),
      ),
    );
  }
}

class Person {
  String name;
  int age;

  Person(this.name, this.age);
  Person.guest()
      : name = 'Guest',
        age = 0;

  String introduce() => 'I am $name, $age years old';
}

// Null Safety Demo
class _DartNullSafetyDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    String? nullableString;
    String name = 'Flutter';

    return Card(
      color: Colors.blue[50],
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Live Demo:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('nullableString ?? "Default": ${nullableString ?? "Default"}'),
            Text('name.length: ${name.length}'),
            Text('nullableString?.length: ${_getNullableLength(nullableString)}'),
          ],
        ),
      ),
    );
  }

  String _getNullableLength(String? str) {
    return str?.length.toString() ?? "null";
  }
}

// Async Demo
class _DartAsyncDemo extends StatefulWidget {
  @override
  State<_DartAsyncDemo> createState() => _DartAsyncDemoState();
}

class _DartAsyncDemoState extends State<_DartAsyncDemo> {
  String _asyncResult = 'Not loaded';
  bool _isLoading = false;

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _asyncResult = 'Loading...';
    });

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
      _asyncResult = 'Data loaded successfully!';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blue[50],
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Live Demo:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Status: $_asyncResult'),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _isLoading ? null : _loadData,
              child: Text(_isLoading ? 'Loading...' : 'Load Async Data'),
            ),
          ],
        ),
      ),
    );
  }
}
