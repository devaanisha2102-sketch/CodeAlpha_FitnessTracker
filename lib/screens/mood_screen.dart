import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MoodScreen extends StatefulWidget {
  const MoodScreen({super.key});

  @override
  State<MoodScreen> createState() => _MoodScreenState();
}

class _MoodScreenState extends State<MoodScreen> {
  String _selectedMood = '';
  String _suggestion = '';

  final List<Map<String, String>> _moods = [
    {'emoji': '😄', 'label': 'Happy', 'workout': 'HIIT or Running! 🏃'},
    {'emoji': '😴', 'label': 'Tired', 'workout': 'Light Yoga or Stretching 🧘'},
    {'emoji': '😤', 'label': 'Stressed', 'workout': 'Boxing or Cycling! 🥊'},
    {'emoji': '😊', 'label': 'Calm', 'workout': 'Swimming or Walking 🏊'},
    {'emoji': '💪', 'label': 'Energetic', 'workout': 'Weight Training! 🏋️'},
    {'emoji': '😢', 'label': 'Sad', 'workout': 'Dance Workout! 💃'},
  ];

  Future<void> _selectMood(Map<String, String> mood) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _selectedMood = mood['emoji']!;
      _suggestion = mood['workout']!;
    });
    await prefs.setString('todayMood', mood['emoji']!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0FAF4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        title: const Text('Mood Tracker',
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 10),
                const Text('How are you feeling today?',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B5E20))),
                const SizedBox(height: 24),
                GridView.count(
                  crossAxisCount: 3,
                  shrinkWrap: true,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.1,
                  children: _moods.map((mood) {
                    final isSelected = _selectedMood == mood['emoji'];
                    return GestureDetector(
                      onTap: () => _selectMood(mood),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFFE8F5E9)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF2E7D32)
                                : Colors.grey.shade200,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(mood['emoji']!,
                                style: const TextStyle(fontSize: 32)),
                            const SizedBox(height: 6),
                            Text(mood['label']!,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: isSelected
                                      ? const Color(0xFF1B5E20)
                                      : Colors.grey.shade700,
                                )),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),
                if (_suggestion.isNotEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                          color: const Color(0xFF2E7D32).withOpacity(0.3)),
                    ),
                    child: Column(
                      children: [
                        const Text('🤖 AI Suggests:',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1B5E20))),
                        const SizedBox(height: 8),
                        Text(_suggestion,
                            style: const TextStyle(
                                fontSize: 16,
                                color: Color(0xFF2E7D32),
                                fontWeight: FontWeight.w500)),
                      ],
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
