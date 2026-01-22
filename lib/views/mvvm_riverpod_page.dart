import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_knowledge_base/viewmodels/users_viewmodel.dart';

/// View: MVVM architecture with Riverpod state management
/// 
/// Architecture:
/// - Model: User, UsersState (data structures)
/// - View: This widget (UI)
/// - ViewModel: UsersViewModel (business logic & state)
/// 
/// Benefits of Riverpod:
/// - Compile-time safety
/// - No BuildContext needed
/// - Easy testing
/// - Automatic disposal
class MvvmRiverpodPage extends ConsumerStatefulWidget {
  const MvvmRiverpodPage({super.key});

  @override
  ConsumerState<MvvmRiverpodPage> createState() => _MvvmRiverpodPageState();
}

class _MvvmRiverpodPageState extends ConsumerState<MvvmRiverpodPage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Watch the state from the ViewModel
    final usersState = ref.watch(usersViewModelProvider);
    final viewModel = ref.read(usersViewModelProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('MVVM + Riverpod'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => _showArchitectureInfo(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // Architecture explanation card
          Card(
            margin: const EdgeInsets.all(16),
            color: Colors.purple[50],
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'MVVM with Riverpod',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '• Model: User, UsersState (data)\n'
                    '• View: This widget (UI)\n'
                    '• ViewModel: UsersViewModel (logic)\n'
                    '• Riverpod: StateNotifierProvider',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ),

          // Add user form
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Name',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _emailController,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: () => _addUser(viewModel),
                      icon: const Icon(Icons.add),
                      label: const Text('Add User'),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Error message
          if (usersState.error != null)
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.error, color: Colors.red),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      usersState.error!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => viewModel.clearError(),
                  ),
                ],
              ),
            ),

          // User list
          Expanded(
            child: usersState.isLoading
                ? const Center(child: CircularProgressIndicator())
                : usersState.users.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.people_outline,
                                size: 64, color: Colors.grey),
                            const SizedBox(height: 16),
                            const Text(
                              'No users yet',
                              style: TextStyle(fontSize: 18, color: Colors.grey),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              onPressed: () => viewModel.loadUsers(),
                              icon: const Icon(Icons.cloud_download),
                              label: const Text('Load from API'),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: usersState.users.length,
                        itemBuilder: (context, index) {
                          final user = usersState.users[index];
                          return ListTile(
                            leading: CircleAvatar(
                              child: Text(user.name[0].toUpperCase()),
                            ),
                            title: Text(user.name),
                            subtitle: Text(user.email),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => viewModel.deleteUser(user.id),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
      floatingActionButton: usersState.users.isEmpty
          ? null
          : FloatingActionButton(
              onPressed: () => viewModel.loadUsers(),
              tooltip: 'Refresh from API',
              child: const Icon(Icons.refresh),
            ),
    );
  }

  void _addUser(UsersViewModel viewModel) {
    if (_nameController.text.isNotEmpty && _emailController.text.isNotEmpty) {
      viewModel.addUser(_nameController.text, _emailController.text);
      _nameController.clear();
      _emailController.clear();
      FocusScope.of(context).unfocus();
    }
  }

  void _showArchitectureInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('MVVM Architecture'),
        content: const SingleChildScrollView(
          child: Text(
            'Model-View-ViewModel (MVVM)\n\n'
            'MODEL:\n'
            '• User: Data entity\n'
            '• UsersState: State container\n\n'
            'VIEW:\n'
            '• MvvmRiverpodPage: UI layer\n'
            '• Watches ViewModel state\n'
            '• Displays data & handles input\n\n'
            'VIEWMODEL:\n'
            '• UsersViewModel: Business logic\n'
            '• Manages state with StateNotifier\n'
            '• Communicates with Service layer\n\n'
            'RIVERPOD BENEFITS:\n'
            '• Compile-time safety\n'
            '• No BuildContext needed\n'
            '• Easy dependency injection\n'
            '• Automatic disposal\n'
            '• Better testability',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it!'),
          ),
        ],
      ),
    );
  }
}
