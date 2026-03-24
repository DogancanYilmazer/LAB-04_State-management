import 'package:flutter/material.dart';
import 'screens/counter_screen.dart';

// main() is the entry point — Dart starts here
// runApp() inflates the widget and attaches it to the screen
void main() => runApp(const MyApp());

// MyApp is StatelessWidget — it never changes, just configures
class MyApp extends StatelessWidget {
 const MyApp({super.key});

 @override
 Widget build(BuildContext context) {
  return const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: const CounterScreen(),
    );
  }
}