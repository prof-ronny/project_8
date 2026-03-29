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
      appBar: AppBar(title: const Text('Images - Step 5')),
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
            return GalleryItem(url: urls[index]);
          },
        ),
      ),
    );
  }
}

class GalleryItem extends StatefulWidget {
  final String url;
  const GalleryItem({super.key, required this.url});
  @override
  State<GalleryItem> createState() => _GalleryItemState();
}

class _GalleryItemState extends State<GalleryItem> {
  bool favorite = false;
  @override
  Widget build(BuildContext context) {
    return Semantics(
      label:
          'Image ${favorite ? "marked as favorite" : "not marked as favorite"}',
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(widget.url, fit: BoxFit.cover),
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: Tooltip(
              message: favorite ? 'Remove from favorites' : 'Add to favorites',
              child: IconButton(
                icon: Icon(
                  favorite ? Icons.favorite : Icons.favorite_border,
                  color: Colors.redAccent,
                ),
                onPressed: () {
                  setState(() => favorite = !favorite);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
