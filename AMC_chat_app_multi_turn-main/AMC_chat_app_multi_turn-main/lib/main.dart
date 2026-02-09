import 'package:flutter/material.dart';
import 'screens/bots_home_screen.dart';

void main() {
  runApp(const ChatApp());
}

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat UI Lab - Complete ✅',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const BotsHomeScreen(),
      debugShowCheckedModeBanner: false,  // Clean screen
    );
  }
}