import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class WorkoutScreen extends StatefulWidget {
  const WorkoutScreen({super.key});

  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  List<Map<String, dynamic>> _workouts = [];
  final _nameController = TextEditingController();
  final _durationController = TextEditingController();
  final _caloriesController = TextEditingController();
  String _selectedType = 'Cardio';
  final List<String> _workoutTypes = [
    'Cardio',
    'Strength',
    'Yoga',
    'HIIT',
    'Swimming'
  ];

  @override
  void initState() {
    super.initState();
    _loadWorkouts();
  }

  Future<void> _loadWorkouts() async {
  final prefs = await SharedPreferences.getInstance();
  final data = prefs.getString('workouts');
  if (data != null) {
    setState(() {
      _workouts = List<Map<String, dynamic>>.from(jsonDecode(data));
    });
  } else {
    setState(() {
      _workouts = [
        {
          'name': 'Morning Run',
          'type': 'Cardio',
          'duration': '30',
          'calories': '250',
          'date': DateTime.now().toString().substring(0, 10),
        },
        {
          'name': 'Push Ups',
          'type': 'Strength',
          'duration': '20',
          'calories': '150',
          'date': DateTime.now().toString().substring(0, 10),
        },
        {
          'name': 'Yoga Flow',
          'type': 'Yoga',
          'duration': '45',
          'calories': '180',
          'date': DateTime.now().toString().substring(0, 10),
        },
      ];
    });
  }
}

  Future<void> _saveWorkouts() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('workouts', jsonEncode(_workouts));
    final lastDate = prefs.getString('lastWorkoutDate') ?? '';
    final today = DateTime.now().toString().substring(0, 10);
    if (lastDate != today) {
      final streak = (prefs.getInt('streak') ?? 0) + 1;
      await prefs.setInt('streak', streak);
      await prefs.setString('lastWorkoutDate', today);
    }
  }

  void _addWorkout() {
    if (_nameController.text.isEmpty) return;
    setState(() {
      _workouts.insert(0, {
        'name': _nameController.text,
        'type': _selectedType,
        'duration': _durationController.text,
        'calories': _caloriesController.text,
        'date': DateTime.now().toString().substring(0, 10),
      });
    });
    _saveWorkouts();
    _nameController.clear();
    _durationController.clear();
    _caloriesController.clear();
    Navigator.pop(context);
  }

  void _showAddWorkout() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Add Workout',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B5E20))),
            const SizedBox(height: 16),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Workout Name',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                prefixIcon:
                    const Icon(Icons.fitness_center, color: Color(0xFF2E7D32)),
              ),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: _selectedType,
              items: _workoutTypes
                  .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                  .toList(),
              onChanged: (val) => setState(() => _selectedType = val!),
              decoration: InputDecoration(
                labelText: 'Type',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                prefixIcon:
                    const Icon(Icons.category, color: Color(0xFF2E7D32)),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _durationController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Duration (mins)',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                      prefixIcon:
                          const Icon(Icons.timer, color: Color(0xFF2E7D32)),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _caloriesController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Calories',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                      prefixIcon: const Icon(Icons.local_fire_department,
                          color: Color(0xFF2E7D32)),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _addWorkout,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Add Workout',
                    style:
                        TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Color _typeColor(String type) {
    switch (type) {
      case 'Cardio':
        return const Color(0xFFE65100);
      case 'Strength':
        return const Color(0xFF1565C0);
      case 'Yoga':
        return const Color(0xFF6A1B9A);
      case 'HIIT':
        return const Color(0xFFC62828);
      case 'Swimming':
        return const Color(0xFF00838F);
      default:
        return const Color(0xFF2E7D32);
    }
  }

  String _typeEmoji(String type) {
    switch (type) {
      case 'Cardio':
        return '🏃';
      case 'Strength':
        return '🏋️';
      case 'Yoga':
        return '🧘';
      case 'HIIT':
        return '💥';
      case 'Swimming':
        return '🏊';
      default:
        return '💪';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0FAF4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        title: const Text('Workout Log',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddWorkout,
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Workout'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: _workouts.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('🏃', style: TextStyle(fontSize: 60)),
                      SizedBox(height: 16),
                      Text('No workouts yet!',
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1B5E20))),
                      SizedBox(height: 8),
                      Text('Tap + to log your first workout',
                          style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _workouts.length,
                  itemBuilder: (context, index) {
                    final w = _workouts[index];
                    final color = _typeColor(w['type']);
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: color.withOpacity(0.2)),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        leading: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                              child: Text(_typeEmoji(w['type']),
                                  style: const TextStyle(fontSize: 22))),
                        ),
                        title: Text(w['name'],
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: Color(0xFF1B5E20))),
                        subtitle: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                  color: color.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(6)),
                              child: Text(w['type'],
                                  style: TextStyle(
                                      fontSize: 10,
                                      color: color,
                                      fontWeight: FontWeight.bold)),
                            ),
                            const SizedBox(width: 6),
                            Text(
                                '${w['duration']} min  •  ${w['calories']} cal',
                                style: const TextStyle(
                                    fontSize: 11, color: Colors.grey)),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(w['date'],
                                style: const TextStyle(
                                    fontSize: 10, color: Colors.grey)),
                            const SizedBox(width: 4),
                            GestureDetector(
                              onTap: () {
                                setState(() => _workouts.removeAt(index));
                                _saveWorkouts();
                              },
                              child: const Icon(Icons.delete_outline,
                                  color: Colors.redAccent, size: 20),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
