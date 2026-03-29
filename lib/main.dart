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
      home: const ImageGallery(),
    );
  }
}

class ImageGallery extends StatelessWidget {
  const ImageGallery({super.key});
  @override
  Widget build(BuildContext context) {
    final urls = List.generate(12, (i) => 'https://picsum.photos/seed/$i/400');

    return Scaffold(
      appBar: AppBar(title: const Text('Images - Step 3')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: urls.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          itemBuilder: (context, index) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(urls[index], fit: BoxFit.cover),
            );
          },
        ),
      ),
    );
  }
}
