import 'package:flutter/material.dart';

/// View: MVVM with basic Flutter setState
/// 
/// This demonstrates MVVM architecture using built-in Flutter state management
/// Simpler than Riverpod but still follows MVVM principles
class MvvmSetStatePage extends StatefulWidget {
  const MvvmSetStatePage({super.key});

  @override
  State<MvvmSetStatePage> createState() => _MvvmSetStatePageState();
}

class _MvvmSetStatePageState extends State<MvvmSetStatePage> {
  // ViewModel instance
  late final TaskViewModel _viewModel;

  final _taskController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _viewModel = TaskViewModel(
      onStateChanged: () => setState(() {}), // Rebuild when state changes
    );
  }

  @override
  void dispose() {
    _taskController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MVVM + setState'),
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
            color: Colors.blue[50],
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'MVVM with setState',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '• Model: Task (data)\n'
                    '• View: This widget (UI)\n'
                    '• ViewModel: TaskViewModel (logic)\n'
                    '• State: Built-in setState callback',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ),

          // Add task form
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _taskController,
                        decoration: const InputDecoration(
                          labelText: 'New Task',
                          border: OutlineInputBorder(),
                        ),
                        onSubmitted: (_) => _addTask(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      onPressed: _addTask,
                      icon: const Icon(Icons.add),
                      label: const Text('Add'),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Stats
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatCard(
                  'Total',
                  _viewModel.totalTasks.toString(),
                  Colors.blue,
                ),
                _buildStatCard(
                  'Completed',
                  _viewModel.completedTasks.toString(),
                  Colors.green,
                ),
                _buildStatCard(
                  'Pending',
                  _viewModel.pendingTasks.toString(),
                  Colors.orange,
                ),
              ],
            ),
          ),

          // Task list
          Expanded(
            child: _viewModel.tasks.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.task_outlined, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'No tasks yet',
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Add a task to get started!',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _viewModel.tasks.length,
                    itemBuilder: (context, index) {
                      final task = _viewModel.tasks[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: ListTile(
                          leading: Checkbox(
                            value: task.isCompleted,
                            onChanged: (_) => _viewModel.toggleTask(task.id),
                          ),
                          title: Text(
                            task.title,
                            style: TextStyle(
                              decoration: task.isCompleted
                                  ? TextDecoration.lineThrough
                                  : null,
                              color: task.isCompleted
                                  ? Colors.grey
                                  : Colors.black,
                            ),
                          ),
                          subtitle: Text(
                            _formatDateTime(task.createdAt),
                            style: const TextStyle(fontSize: 12),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _viewModel.deleteTask(task.id),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: _viewModel.tasks.isNotEmpty
          ? FloatingActionButton(
              onPressed: () => _viewModel.clearCompleted(),
              tooltip: 'Clear completed tasks',
              child: const Icon(Icons.clear_all),
            )
          : null,
    );
  }

  void _addTask() {
    if (_taskController.text.isNotEmpty) {
      _viewModel.addTask(_taskController.text);
      _taskController.clear();
      FocusScope.of(context).unfocus();
    }
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Expanded(
      child: Card(
        color: color.withValues(alpha: 0.1),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')} - '
        '${dateTime.day}/${dateTime.month}/${dateTime.year}';
  }

  void _showArchitectureInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('MVVM with setState'),
        content: const SingleChildScrollView(
          child: Text(
            'Model-View-ViewModel (MVVM)\n\n'
            'MODEL:\n'
            '• Task: Simple data class\n'
            '• Contains data only\n\n'
            'VIEW:\n'
            '• MvvmSetStatePage: UI layer\n'
            '• Calls ViewModel methods\n'
            '• Uses setState for updates\n\n'
            'VIEWMODEL:\n'
            '• TaskViewModel: Business logic\n'
            '• Manages task list\n'
            '• Notifies View via callback\n\n'
            'BENEFITS:\n'
            '• Clear separation of concerns\n'
            '• Easier to test logic\n'
            '• No external dependencies\n'
            '• Simple to understand\n\n'
            'WHEN TO USE:\n'
            '• Small to medium apps\n'
            '• Simple state needs\n'
            '• No complex dependencies',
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

// ============================================================================
// MODEL LAYER
// ============================================================================

/// Model: Represents a task entity
class Task {
  final String id;
  final String title;
  final bool isCompleted;
  final DateTime createdAt;

  Task({
    required this.id,
    required this.title,
    this.isCompleted = false,
    required this.createdAt,
  });

  /// Create a copy with updated fields
  Task copyWith({
    String? id,
    String? title,
    bool? isCompleted,
    DateTime? createdAt,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

// ============================================================================
// VIEWMODEL LAYER
// ============================================================================

/// ViewModel: Manages task business logic and state
/// Uses callback pattern to notify View of state changes
class TaskViewModel {
  final VoidCallback onStateChanged;

  TaskViewModel({required this.onStateChanged});

  // Private state
  final List<Task> _tasks = [];

  // Public getters (expose state to View)
  List<Task> get tasks => List.unmodifiable(_tasks);
  
  int get totalTasks => _tasks.length;
  
  int get completedTasks => _tasks.where((t) => t.isCompleted).length;
  
  int get pendingTasks => _tasks.where((t) => !t.isCompleted).length;

  // Business logic methods
  void addTask(String title) {
    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      createdAt: DateTime.now(),
    );
    _tasks.add(task);
    _notifyChange();
  }

  void toggleTask(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(
        isCompleted: !_tasks[index].isCompleted,
      );
      _notifyChange();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    _notifyChange();
  }

  void clearCompleted() {
    _tasks.removeWhere((task) => task.isCompleted);
    _notifyChange();
  }

  void dispose() {
    // Clean up resources if needed
    _tasks.clear();
  }

  // Private helper to notify View of changes
  void _notifyChange() {
    onStateChanged();
  }
}
