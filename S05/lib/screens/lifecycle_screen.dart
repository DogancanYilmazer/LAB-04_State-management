import 'dart:async';
import 'package:flutter/material.dart';

class LifecycleScreen extends StatefulWidget {
  const LifecycleScreen({super.key});

  State<LifecycleScreen> createState() => _LifecycleScreenState();
}

class _LifecycleScreenState extends State<LifecycleScreen> {
 late Timer _timer;
 int _seconds = 0;
 int _rebuilds = 0;

 // ──────────────────────────────────────────────────────────
 // LIFECYCLE STEP 1: initState()
 // • Called EXACTLY ONCE when widget is inserted into the tree
 // • super.initState() MUST be called FIRST
 // • Safe to call setState() from here IF inside a callback
 // ──────────────────────────────────────────────────────────

 void initState() {
  super.initState();
  print('🟢 initState() — widget is born!');

  _timer = Timer.periodic(const Duration(seconds: 1), (_) {
    setState(() {
      _seconds++;
      print(' ⏱ tick — _seconds: \$_seconds');
    });
  });
}





 // ──────────────────────────────────────────────────────────
 // LIFECYCLE STEP 2: build()
 // • Called once after initState()
 // • Called AGAIN after every setState() call
 // • Must be PURE — no side effects, no network calls here
 // ──────────────────────────────────────────────────────────

 Widget build(BuildContext context) {
  _rebuilds++;
  print('🔨 build() — rebuild #\$_rebuilds');
  return Scaffold(
    appBar: AppBar(title: const Text('Lifecycle Demo')),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Widget alive for:', style: TextStyle(fontSize: 18)),
          Text(
            '$_seconds seconds',
            style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),
          Text(
            'build() called: $_rebuilds times',
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    ),
  );
 }
      






 // ──────────────────────────────────────────────────────────
 // LIFECYCLE STEP 3: dispose()
 // • Called EXACTLY ONCE when widget is removed from the tree
 // • Cancel timers, dispose controllers, close streams HERE
 // • super.dispose() MUST be called LAST
 // ──────────────────────────────────────────────────────────

 void dispose() {
  _timer.cancel();
  print('🔴 dispose() — widget destroyed!');
  super.dispose();
 }
}

