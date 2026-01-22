import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_knowledge_base/models/user.dart';

/// Service: Handles API calls and business logic
class UserService {
  final String baseUrl = 'https://jsonplaceholder.typicode.com';

  /// Fetch users from API
  Future<List<User>> fetchUsers() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/users'));

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => User.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load users: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  /// Simulate creating a new user
  Future<User> createUser(String name, String email) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    return User(
      id: DateTime.now().millisecondsSinceEpoch,
      name: name,
      email: email,
    );
  }

  /// Simulate deleting a user
  Future<void> deleteUser(int userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // In real app, would make DELETE request to API
  }
}
