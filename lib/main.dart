import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ******************************
// Habit Model
// *****************************
class Habit {
  final String name;
  final String type; // 'good', 'bad', or 'neutral'

  Habit({required this.name, required this.type});
}

// ****************************
// Main App
// ****************************
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Habit Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.purple),
      home: const HabitTrackerScreen(),
    );
  }
}

// -----------------------------
// Habit Tracker Screen
// -----------------------------
class HabitTrackerScreen extends StatefulWidget {
  const HabitTrackerScreen({super.key});

  @override
  State<HabitTrackerScreen> createState() => _HabitTrackerScreenState();
}

class _HabitTrackerScreenState extends State<HabitTrackerScreen> {
  final TextEditingController _controller = TextEditingController();
  String _selectedType = 'good';
  List<Habit> habits = [
    Habit(name: 'Morning Walk', type: 'good'),
    Habit(name: 'Too much phone', type: 'bad'),
  ];

  void addHabit() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        habits = [
          ...habits,
          Habit(name: _controller.text, type: _selectedType),
        ];
      });
      _controller.clear();
    }
  }

  void removeHabit(Habit h) {
    setState(() {
      habits = habits.where((habit) => habit != h).toList();
    });
  }

  IconData getIcon(String type) {
    switch (type) {
      case 'good':
        return Icons.thumb_up;
      case 'bad':
        return Icons.thumb_down;
      default:
        return Icons.circle_outlined;
    }
  }

  Color getColor(String type) {
    switch (type) {
      case 'good':
        return Colors.green;
      case 'bad':
        return Colors.red;
      default:
        return Colors.yellow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Habit Tracker',
          style: TextStyle(fontWeight: FontWeight.bold,),
        ),
        backgroundColor: Colors.purple[200],
      ),
      body: Column(
        children: [
          // Input section
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Enter new habit',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: _selectedType,
                  items: const [
                    DropdownMenuItem(value: 'good', child: Text('Good')),
                    DropdownMenuItem(value: 'bad', child: Text('Bad')),
                    DropdownMenuItem(value: 'neutral', child: Text('Neutral')),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedType = value!;
                    });
                  },
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: addHabit, child: const Text('Add')),
              ],
            ),
          ),

          // Habit List
          Expanded(
            child: ListView.builder(
              itemCount: habits.length,
              itemBuilder: (context, index) {
                final h = habits[index];
                return ListTile(
                  leading: Icon(getIcon(h.type), color: getColor(h.type)),
                  title: Text(h.name),
                  subtitle: Text(h.type.toUpperCase()),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () => removeHabit(h),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
