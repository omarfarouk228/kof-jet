
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../models/image_item.dart';

class FullScreenImageScreen extends StatefulWidget {
  final int initialIndex;

  const FullScreenImageScreen({super.key, required this.initialIndex});

  @override
  State<FullScreenImageScreen> createState() => _FullScreenImageScreenState();
}

class _FullScreenImageScreenState extends State<FullScreenImageScreen> {
  late final PageController _pageController;
  late int _currentPage;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.initialIndex);
    _currentPage = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    final images = Provider.of<FavoritesProvider>(context).images;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: images.length,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            itemBuilder: (context, index) {
              final image = images[index];
              return Hero(
                tag: image.id,
                child: InteractiveViewer(
                  child: Image.network(
                    image.imageUrl,
                    fit: BoxFit.contain,
                    loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) {
                        return child;
                      }
                      return Shimmer.fromColors(
                        baseColor: Colors.grey[800]!,
                        highlightColor: Colors.grey[700]!,
                        child: Container(
                          color: Colors.black,
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
          Positioned(
            top: 40,
            left: 20,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white, size: 30),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          Positioned(
            bottom: 40,
            right: 20,
            child: Consumer<FavoritesProvider>(
              builder: (context, favoritesProvider, child) {
                final image = images[_currentPage];
                return IconButton(
                  icon: Icon(
                    image.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: Colors.pink,
                    size: 30,
                  ),
                  onPressed: () {
                    favoritesProvider.toggleFavorite(image.id);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
