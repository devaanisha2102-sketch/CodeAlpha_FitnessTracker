import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:percent_indicator/percent_indicator.dart';

class WaterScreen extends StatefulWidget {
  const WaterScreen({super.key});

  @override
  State<WaterScreen> createState() => _WaterScreenState();
}

class _WaterScreenState extends State<WaterScreen> {
  int _glasses = 0;
  final int _goal = 8;

  @override
  void initState() {
    super.initState();
    _loadWater();
  }

  Future<void> _loadWater() async {
    final prefs = await SharedPreferences.getInstance();
    final lastDate = prefs.getString('waterDate') ?? '';
    final today = DateTime.now().toString().substring(0, 10);
    if (lastDate != today) {
      await prefs.setInt('glasses', 0);
      await prefs.setString('waterDate', today);
    }
    setState(() {
      _glasses = prefs.getInt('glasses') ?? 0;
    });
  }

  Future<void> _addGlass() async {
    if (_glasses >= _goal) return;
    final prefs = await SharedPreferences.getInstance();
    setState(() => _glasses++);
    await prefs.setInt('glasses', _glasses);
  }

  Future<void> _removeGlass() async {
    if (_glasses <= 0) return;
    final prefs = await SharedPreferences.getInstance();
    setState(() => _glasses--);
    await prefs.setInt('glasses', _glasses);
  }

  @override
  Widget build(BuildContext context) {
    final percent = _glasses / _goal;
    return Scaffold(
      backgroundColor: const Color(0xFFF0FAF4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        title: const Text('Water Intake',
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Daily Water Goal',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B5E20))),
                const SizedBox(height: 6),
                Text('$_glasses / $_goal glasses',
                    style: const TextStyle(
                        fontSize: 15, color: Color(0xFF00838F))),
                const SizedBox(height: 30),
                CircularPercentIndicator(
                  radius: 110,
                  lineWidth: 14,
                  percent: percent.clamp(0.0, 1.0),
                  center: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('💧', style: TextStyle(fontSize: 36)),
                      Text('${(percent * 100).toInt()}%',
                          style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF00838F))),
                    ],
                  ),
                  progressColor: const Color(0xFF00838F),
                  backgroundColor: const Color(0xFFB2EBF2),
                ),
                const SizedBox(height: 36),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: _removeGlass,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFEBEE),
                        foregroundColor: const Color(0xFFC62828),
                        minimumSize: const Size(60, 60),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      child: const Icon(Icons.remove, size: 28),
                    ),
                    const SizedBox(width: 30),
                    ElevatedButton(
                      onPressed: _addGlass,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00838F),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(60, 60),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      child: const Icon(Icons.add, size: 28),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                if (_glasses >= _goal)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: const Color(0xFF2E7D32).withOpacity(0.3)),
                    ),
                    child: const Text('🎉 Daily goal reached! Great job!',
                        style: TextStyle(
                            color: Color(0xFF2E7D32),
                            fontSize: 15,
                            fontWeight: FontWeight.bold)),
                  ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 6,
                  children: List.generate(
                      _goal,
                      (i) => Icon(
                            Icons.water_drop,
                            color: i < _glasses
                                ? const Color(0xFF00838F)
                                : Colors.grey.shade300,
                            size: 30,
                          )),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
