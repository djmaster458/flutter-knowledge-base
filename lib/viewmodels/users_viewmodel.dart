import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_knowledge_base/models/user.dart';
import 'package:flutter_knowledge_base/services/user_service.dart';

/// Provider: Makes UserService available throughout the app
final userServiceProvider = Provider<UserService>((ref) {
  return UserService();
});

/// ViewModel: Manages state and business logic with Riverpod
class UsersViewModel extends StateNotifier<UsersState> {
  final UserService _userService;

  UsersViewModel(this._userService) : super(UsersState());

  /// Load users from API
  Future<void> loadUsers() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final users = await _userService.fetchUsers();
      state = state.copyWith(
        users: users,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  /// Add a new user
  Future<void> addUser(String name, String email) async {
    try {
      final newUser = await _userService.createUser(name, email);
      state = state.copyWith(
        users: [...state.users, newUser],
      );
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  /// Delete a user
  Future<void> deleteUser(int userId) async {
    try {
      await _userService.deleteUser(userId);
      state = state.copyWith(
        users: state.users.where((user) => user.id != userId).toList(),
      );
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  /// Clear error message
  void clearError() {
    state = state.copyWith(error: null);
  }
}

/// Provider: Exposes the ViewModel to the UI
final usersViewModelProvider =
    StateNotifierProvider<UsersViewModel, UsersState>((ref) {
  final userService = ref.watch(userServiceProvider);
  return UsersViewModel(userService);
});
