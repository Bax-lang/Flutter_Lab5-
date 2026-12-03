import 'dart:math';
import 'package:flutter/material.dart';
import 'styled_text.dart';

final randomizer = Random();

class FactViewer extends StatefulWidget {
  const FactViewer({super.key});

  @override
  State<FactViewer> createState() {
    return _FactViewerState();
  }
}

class _FactViewerState extends State<FactViewer> {
  var currentIndex = 0;

  final List<Map<String, String>> facts = [
    {
      'image': 'assets/images/fact1.png',
      'title': 'Солнце',
      'text': 'Свет от Солнца долетает до Земли примерно за 8 минут и 20 секунд.',
    },
    {
      'image': 'assets/images/fact2.png',
      'title': 'Луна',
      'text': 'Следы астронавтов на Луне сохранятся миллионы лет, так как там нет ветра и воды.',
    },
    {
      'image': 'assets/images/fact3.png',
      'title': 'Сатурн',
      'text': 'Плотность Сатурна меньше плотности воды — в гигантском океане он бы не утонул.',
    },
    {
      'image': 'assets/images/fact4.png',
      'title': 'Космос',
      'text': 'В открытом космосе царит полная тишина, так как там нет воздуха для передачи звука.',
    },
  ];

  void nextFact() {
    setState(() {
      int newIndex;
      do {
        newIndex = randomizer.nextInt(facts.length);
      } while (newIndex == currentIndex);
      currentIndex = newIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentFact = facts[currentIndex];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          StyledText(currentFact['title']!, fontSize: 32),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              currentFact['image']!,
              width: 260,
              height: 260,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 24),
          StyledText(currentFact['text']!, fontSize: 20),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: nextFact,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            child: const Text('Следующий факт'),
          ),
        ],
      ),
    );
  }
}
