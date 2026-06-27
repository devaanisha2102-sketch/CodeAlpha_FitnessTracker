import 'package:flutter/material.dart';

class AiCoachScreen extends StatefulWidget {
  const AiCoachScreen({super.key});

  @override
  State<AiCoachScreen> createState() => _AiCoachScreenState();
}

class _AiCoachScreenState extends State<AiCoachScreen> {
  String _goal = 'Weight Loss';
  String _level = 'Beginner';
  List<String> _plan = [];

  final List<String> _goals = [
    'Weight Loss',
    'Muscle Gain',
    'Endurance',
    'Flexibility',
    'Stay Active'
  ];
  final List<String> _levels = ['Beginner', 'Intermediate', 'Advanced'];

  final Map<String, Map<String, List<String>>> _workoutPlans = {
    'Weight Loss': {
      'Beginner': [
        'Mon: 30 min Walk 🚶',
        'Tue: Rest 😴',
        'Wed: 20 min Cycling 🚴',
        'Thu: Rest 😴',
        'Fri: 30 min Swim 🏊',
        'Sat: Yoga 🧘',
        'Sun: Rest 😴'
      ],
      'Intermediate': [
        'Mon: 45 min Run 🏃',
        'Tue: HIIT 20 min 💥',
        'Wed: Cycling 30 min 🚴',
        'Thu: Rest 😴',
        'Fri: 45 min Run 🏃',
        'Sat: Swim 30 min 🏊',
        'Sun: Yoga 🧘'
      ],
      'Advanced': [
        'Mon: 1hr Run 🏃',
        'Tue: HIIT 45 min 💥',
        'Wed: Cycling 1hr 🚴',
        'Thu: Swim 45 min 🏊',
        'Fri: HIIT 45 min 💥',
        'Sat: 1hr Run 🏃',
        'Sun: Active Recovery 🧘'
      ],
    },
    'Muscle Gain': {
      'Beginner': [
        'Mon: Chest & Triceps 💪',
        'Tue: Rest 😴',
        'Wed: Back & Biceps 💪',
        'Thu: Rest 😴',
        'Fri: Legs & Shoulders 🦵',
        'Sat: Core 🔥',
        'Sun: Rest 😴'
      ],
      'Intermediate': [
        'Mon: Chest 💪',
        'Tue: Back 💪',
        'Wed: Shoulders 💪',
        'Thu: Arms 💪',
        'Fri: Legs 🦵',
        'Sat: Core & Cardio 🔥',
        'Sun: Rest 😴'
      ],
      'Advanced': [
        'Mon: Chest & Abs 💪',
        'Tue: Back & Traps 💪',
        'Wed: Shoulders & Abs 💪',
        'Thu: Arms 💪',
        'Fri: Legs 🦵',
        'Sat: Full Body 🔥',
        'Sun: Active Recovery 🧘'
      ],
    },
    'Endurance': {
      'Beginner': [
        'Mon: 20 min Jog 🏃',
        'Tue: Rest 😴',
        'Wed: 20 min Swim 🏊',
        'Thu: Rest 😴',
        'Fri: 20 min Cycle 🚴',
        'Sat: Walk 30 min 🚶',
        'Sun: Rest 😴'
      ],
      'Intermediate': [
        'Mon: 5km Run 🏃',
        'Tue: Swim 30 min 🏊',
        'Wed: Cycle 45 min 🚴',
        'Thu: Rest 😴',
        'Fri: 6km Run 🏃',
        'Sat: Long Walk 🚶',
        'Sun: Rest 😴'
      ],
      'Advanced': [
        'Mon: 10km Run 🏃',
        'Tue: Swim 1hr 🏊',
        'Wed: Cycle 1hr 🚴',
        'Thu: 8km Run 🏃',
        'Fri: HIIT 30 min 💥',
        'Sat: 12km Run 🏃',
        'Sun: Rest 😴'
      ],
    },
    'Flexibility': {
      'Beginner': [
        'Mon: Basic Yoga 🧘',
        'Tue: Stretching 15 min',
        'Wed: Yoga 🧘',
        'Thu: Rest 😴',
        'Fri: Pilates 🧘',
        'Sat: Stretching 20 min',
        'Sun: Rest 😴'
      ],
      'Intermediate': [
        'Mon: Yoga Flow 🧘',
        'Tue: Deep Stretch 30 min',
        'Wed: Pilates 🧘',
        'Thu: Yoga 🧘',
        'Fri: Stretch & Foam Roll',
        'Sat: Yoga Flow 🧘',
        'Sun: Rest 😴'
      ],
      'Advanced': [
        'Mon: Advanced Yoga 🧘',
        'Tue: Splits Training',
        'Wed: Pilates Advanced 🧘',
        'Thu: Backbend Practice',
        'Fri: Full Body Stretch',
        'Sat: Yoga Flow 🧘',
        'Sun: Rest 😴'
      ],
    },
    'Stay Active': {
      'Beginner': [
        'Mon: 20 min Walk 🚶',
        'Tue: Light Yoga 🧘',
        'Wed: 20 min Walk 🚶',
        'Thu: Rest 😴',
        'Fri: 20 min Walk 🚶',
        'Sat: Fun Activity 🎯',
        'Sun: Rest 😴'
      ],
      'Intermediate': [
        'Mon: 30 min Walk 🚶',
        'Tue: Yoga 🧘',
        'Wed: Light Jog 🏃',
        'Thu: Swim 🏊',
        'Fri: Cycle 🚴',
        'Sat: Fun Activity 🎯',
        'Sun: Rest 😴'
      ],
      'Advanced': [
        'Mon: Run 🏃',
        'Tue: Yoga 🧘',
        'Wed: HIIT 💥',
        'Thu: Swim 🏊',
        'Fri: Cycle 🚴',
        'Sat: Sports 🏀',
        'Sun: Active Recovery 🧘'
      ],
    },
  };

  void _generatePlan() {
    setState(() {
      _plan = _workoutPlans[_goal]?[_level] ?? [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0FAF4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        title: const Text('AI Coach',
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Your Fitness Goal:',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B5E20))),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: _goal,
                  items: _goals
                      .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                      .toList(),
                  onChanged: (val) => setState(() => _goal = val!),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10)),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 14),
                const Text('Fitness Level:',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B5E20))),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: _level,
                  items: _levels
                      .map((l) => DropdownMenuItem(value: l, child: Text(l)))
                      .toList(),
                  onChanged: (val) => setState(() => _level = val!),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10)),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _generatePlan,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2E7D32),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('🤖 Generate My Plan!',
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 20),
                if (_plan.isNotEmpty) ...[
                  const Text('Your Weekly Plan:',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B5E20))),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView.builder(
                      itemCount: _plan.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color:
                                    const Color(0xFF2E7D32).withOpacity(0.2)),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF2E7D32),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Text('${index + 1}',
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(_plan[index],
                                  style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF1B5E20))),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
