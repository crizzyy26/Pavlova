import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PavlovaPage(),
    );
  }
}

class PavlovaPage extends StatelessWidget {
  const PavlovaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("Anino"),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'assets/images/anino.jpg',
                    height: 220,
                    width: 300,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Strawberry Pavlova',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  'A light meringue dessert topped with cream and fruits.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                buildReviews(),
                const SizedBox(height: 12),
                buildRowTabs(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget buildReviews() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.star, color: Colors.amber, size: 18),
        Icon(Icons.star, color: Colors.amber, size: 18),
        Icon(Icons.star, color: Colors.amber, size: 18),
        Icon(Icons.star, color: Colors.amber, size: 18),
        Icon(Icons.star, color: Colors.amber, size: 18),
        SizedBox(width: 8),
        Text(
          '170 Reviews',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  static Widget buildRowTabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        buildIcon(Icons.kitchen, '25 min'),
        buildIcon(Icons.timer, '1 hr'),
        buildIcon(Icons.restaurant, '4-6'),
      ],
    );
  }

  static Widget buildIcon(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, color: Colors.green),
        const SizedBox(height: 4),
        Text(text),
      ],
    );
  }
}