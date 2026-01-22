import 'package:flutter/material.dart';

/// Demonstrates fundamental Flutter widgets with inline comments for teaching
class WidgetsDemoPage extends StatefulWidget {
  const WidgetsDemoPage({super.key});

  @override
  State<WidgetsDemoPage> createState() => _WidgetsDemoPageState();
}

class _WidgetsDemoPageState extends State<WidgetsDemoPage> {
  int _counter = 0;
  bool _isChecked = false;
  double _sliderValue = 50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Basic Widgets Demo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section: Text Widgets
            _buildSectionTitle('1. Text Widgets'),
            const Text(
              'This is a simple Text widget',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'Styled text with bold and color',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const Divider(height: 32),

            // Section: Buttons
            _buildSectionTitle('2. Buttons'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton(
                  onPressed: () => _showSnackBar('Elevated Button pressed'),
                  child: const Text('Elevated Button'),
                ),
                FilledButton(
                  onPressed: () => _showSnackBar('Filled Button pressed'),
                  child: const Text('Filled Button'),
                ),
                OutlinedButton(
                  onPressed: () => _showSnackBar('Outlined Button pressed'),
                  child: const Text('Outlined Button'),
                ),
                TextButton(
                  onPressed: () => _showSnackBar('Text Button pressed'),
                  child: const Text('Text Button'),
                ),
                IconButton(
                  icon: const Icon(Icons.favorite),
                  onPressed: () => _showSnackBar('Icon Button pressed'),
                  color: Colors.red,
                ),
              ],
            ),
            const Divider(height: 32),

            // Section: Interactive Widgets
            _buildSectionTitle('3. Interactive Widgets'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Text('Counter: '),
                        Text(
                          '$_counter',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () => setState(() => _counter--),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () => setState(() => _counter++),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    CheckboxListTile(
                      title: const Text('Checkbox'),
                      value: _isChecked,
                      onChanged: (value) => setState(() => _isChecked = value!),
                    ),
                    Slider(
                      value: _sliderValue,
                      min: 0,
                      max: 100,
                      divisions: 10,
                      label: _sliderValue.round().toString(),
                      onChanged: (value) => setState(() => _sliderValue = value),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 32),

            // Section: Layout Widgets
            _buildSectionTitle('4. Layout Widgets'),
            const Text('Row (horizontal):'),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildColorBox(Colors.red),
                _buildColorBox(Colors.green),
                _buildColorBox(Colors.blue),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Column (vertical):'),
            const SizedBox(height: 8),
            Row(
              children: [
                Column(
                  children: [
                    _buildColorBox(Colors.orange),
                    const SizedBox(height: 8),
                    _buildColorBox(Colors.purple),
                    const SizedBox(height: 8),
                    _buildColorBox(Colors.teal),
                  ],
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Text(
                    'Rows and Columns are fundamental layout widgets. '
                    'Row arranges children horizontally, Column vertically.',
                  ),
                ),
              ],
            ),
            const Divider(height: 32),

            // Section: Container & Decoration
            _buildSectionTitle('5. Container & Decoration'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.purple, Colors.blue],
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Text(
                'Container with gradient and shadow',
                style: TextStyle(color: Colors.white, fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),
            const Divider(height: 32),

            // Section: Lists
            _buildSectionTitle('6. Lists'),
            const Text('ListView (scrollable list):'),
            const SizedBox(height: 8),
            SizedBox(
              height: 200,
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text('${index + 1}'),
                    ),
                    title: Text('List Item ${index + 1}'),
                    subtitle: Text('Subtitle for item ${index + 1}'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () => _showSnackBar('Tapped item ${index + 1}'),
                  );
                },
              ),
            ),
            const Divider(height: 32),

            // Section: Images & Icons
            _buildSectionTitle('7. Images & Icons'),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: const [
                    Icon(Icons.home, size: 48, color: Colors.blue),
                    SizedBox(height: 8),
                    Text('Icon'),
                  ],
                ),
                Column(
                  children: const [
                    FlutterLogo(size: 48),
                    SizedBox(height: 8),
                    Text('FlutterLogo'),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.image),
                    ),
                    const SizedBox(height: 8),
                    const Text('Placeholder'),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showSnackBar('FAB pressed!'),
        tooltip: 'Floating Action Button',
        child: const Icon(Icons.add),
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

  Widget _buildColorBox(Color color) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }
}
