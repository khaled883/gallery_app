import 'package:flutter/material.dart';
import 'image_screen.dart';

class ThumbnailScreen extends StatelessWidget {
  const ThumbnailScreen({super.key});

  // Predefined image URLs
  final List<String> imageUrls = const [
    'https://picsum.photos/id/10/400/400',
    'https://picsum.photos/id/20/400/400',
    'https://picsum.photos/id/30/400/400',
    'https://picsum.photos/id/40/400/400',
    'https://picsum.photos/id/50/400/400',
    'https://picsum.photos/id/60/400/400',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('Image Gallery',
        style: TextStyle(color: Colors.white),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: GridView.builder(
            itemCount: imageUrls.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ImageScreen(
                        imageUrl: imageUrls[index],
                      ),
                    ),
                  );
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    imageUrls[index],
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
