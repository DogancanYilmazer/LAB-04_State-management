import 'package:flutter/material.dart';
import 'screens/counter_screen.dart';
import 'screens/lifecycle_screen.dart';
import 'screens/todo_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeMenu(),
    );
  }
}




// ── HomeMenu — the main navigation hub ─────────────────────
class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 04 — State')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Button 1 — navigates to CounterScreen
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CounterScreen())),
              child: const Text('Part 2 — Counter'),
            ),
            const SizedBox(height: 16),
            // Button 2 — navigates to LifecycleScreen
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const LifecycleScreen())),
              child: const Text('Part 3 — Lifecycle'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const TodoScreen())),
              child: const Text('Part 5 — To-Do List'),
            )
          ]
        )
      )
    );
  }
}