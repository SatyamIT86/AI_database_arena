import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/ai_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AiProvider()),
      ],
      child: const AiDebateApp(),
    ),
  );
}

class AiDebateApp extends StatelessWidget {
  const AiDebateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Debate Arena',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
