import 'package:flutter/material.dart';

class MuscleMapScreen extends StatefulWidget {
  const MuscleMapScreen({super.key});

  @override
  State<MuscleMapScreen> createState() => _MuscleMapScreenState();
}

class _MuscleMapScreenState extends State<MuscleMapScreen> {
  Set<String> _selectedMuscles = {};

  final List<Map<String, dynamic>> _muscles = [
    {
      'name': 'Chest',
      'emoji': '💪',
      'color': const Color(0xFFC62828),
      'exercises': ['Push Ups', 'Bench Press', 'Chest Fly']
    },
    {
      'name': 'Back',
      'emoji': '🔙',
      'color': const Color(0xFF1565C0),
      'exercises': ['Pull Ups', 'Deadlift', 'Rows']
    },
    {
      'name': 'Shoulders',
      'emoji': '🏋️',
      'color': const Color(0xFFE65100),
      'exercises': ['Overhead Press', 'Lateral Raise', 'Front Raise']
    },
    {
      'name': 'Biceps',
      'emoji': '💪',
      'color': const Color(0xFF2E7D32),
      'exercises': ['Curls', 'Hammer Curls', 'Chin Ups']
    },
    {
      'name': 'Triceps',
      'emoji': '💪',
      'color': const Color(0xFF6A1B9A),
      'exercises': ['Tricep Dips', 'Skull Crushers', 'Pushdowns']
    },
    {
      'name': 'Abs',
      'emoji': '🔥',
      'color': const Color(0xFFF57F17),
      'exercises': ['Crunches', 'Plank', 'Leg Raises']
    },
    {
      'name': 'Legs',
      'emoji': '🦵',
      'color': const Color(0xFF00838F),
      'exercises': ['Squats', 'Lunges', 'Leg Press']
    },
    {
      'name': 'Calves',
      'emoji': '🦶',
      'color': const Color(0xFFAD1457),
      'exercises': ['Calf Raises', 'Jump Rope', 'Box Jumps']
    },
  ];

  void _toggleMuscle(String name) {
    setState(() {
      if (_selectedMuscles.contains(name)) {
        _selectedMuscles.remove(name);
      } else {
        _selectedMuscles.add(name);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final selected =
        _muscles.where((m) => _selectedMuscles.contains(m['name'])).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF0FAF4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        title: const Text('Muscle Map',
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          if (_selectedMuscles.isNotEmpty)
            TextButton(
              onPressed: () => setState(() => _selectedMuscles.clear()),
              child:
                  const Text('Clear', style: TextStyle(color: Colors.white70)),
            ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text('Tap muscles you worked today!',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B5E20))),
                const SizedBox(height: 14),
                GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  children: _muscles.map((muscle) {
                    final isSelected =
                        _selectedMuscles.contains(muscle['name']);
                    final color = muscle['color'] as Color;
                    return GestureDetector(
                      onTap: () => _toggleMuscle(muscle['name']),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? color.withOpacity(0.15)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected ? color : Colors.grey.shade200,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(muscle['emoji'],
                                style: const TextStyle(fontSize: 22)),
                            const SizedBox(height: 4),
                            Text(muscle['name'],
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color:
                                      isSelected ? color : Colors.grey.shade700,
                                )),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                if (selected.isNotEmpty) ...[
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Today's Exercises:",
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B5E20))),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView.builder(
                      itemCount: selected.length,
                      itemBuilder: (context, index) {
                        final muscle = selected[index];
                        final color = muscle['color'] as Color;
                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: color.withOpacity(0.2)),
                          ),
                          child: ExpansionTile(
                            leading: Text(muscle['emoji'],
                                style: const TextStyle(fontSize: 22)),
                            title: Text(muscle['name'],
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                    color: color)),
                            children: (muscle['exercises'] as List<String>)
                                .map((ex) => ListTile(
                                      dense: true,
                                      leading: Icon(Icons.fitness_center,
                                          color: color, size: 18),
                                      title: Text(ex,
                                          style: const TextStyle(fontSize: 13)),
                                    ))
                                .toList(),
                          ),
                        );
                      },
                    ),
                  ),
                ] else
                  const Expanded(
                    child: Center(
                      child: Text('Tap muscles above\nto see exercises! 💪',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, color: Colors.grey)),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
