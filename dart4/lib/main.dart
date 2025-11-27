import 'package:flutter/material.dart';
import 'screens/simple_meditate_screen.dart';
import 'screens/simple_welcome_screen.dart';
import 'screens/complex_menu_screen.dart';
import 'screens/complex_profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Layouts',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Layouts Demo'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            _buildNavButton(context, 'Simple: Meditate', const SimpleMeditateScreen()),
            const SizedBox(height: 16),
            _buildNavButton(context, 'Simple: Welcome', const SimpleWelcomeScreen()),
            const SizedBox(height: 16),
            _buildNavButton(context, 'Complex: Popular Menu', const ComplexMenuScreen()),
            const SizedBox(height: 16),
            _buildNavButton(context, 'Complex: Organizer Profile', const ComplexProfileScreen()),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(BuildContext context, String label, Widget screen) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screen),
        );
      },
      child: Text(label),
    );
  }
}

