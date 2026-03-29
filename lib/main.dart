import 'package:flutter/material.dart';

void main() {
  runApp(const MediaIconApp());
}

class MediaIconApp extends StatelessWidget {
  const MediaIconApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Media and Icons',
      theme: ThemeData(useMaterial3: true),
      home: const BasicImageScreen(),
    );
  }
}

class BasicImageScreen extends StatelessWidget {
  const BasicImageScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Images - Step 1')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Local image (asset)
            Image.asset(
              'assets/images/flutter_logo.png',
              width: 120,
              height: 120,
            ),
            const SizedBox(height: 24),
            // Network image
            Image.network('https://picsum.photos/250', width: 400, height: 150),
          ],
        ),
      ),
    );
  }
}
