
import 'package:flutter/material.dart';

class ImageItem {
  final String id;
  final String imageUrl;
  final String tag;
  bool isFavorite;

  ImageItem({
    required this.id,
    required this.imageUrl,
    required this.tag,
    this.isFavorite = false,
  });
}

class FavoritesProvider with ChangeNotifier {
  final List<ImageItem> _images = [
    ImageItem(id: '1', imageUrl: 'https://images.unsplash.com/photo-1469474968028-56623f02e42e?q=80&w=3087&auto=format&fit=crop', tag: 'nature'),
    ImageItem(id: '2', imageUrl: 'https://images.unsplash.com/photo-1527631746610-bca00a040d60?q=80&w=2835&auto=format&fit=crop', tag: 'travel'),
    ImageItem(id: '3', imageUrl: 'https://images.unsplash.com/photo-1527631746610-bca00a040d60?q=80&w=2835&auto=format&fit=crop', tag: 'architecture'),
    ImageItem(id: '4', imageUrl: 'https://images.unsplash.com/photo-1447752875215-b2761acb3c5d?q=80&w=2940&auto=format&fit=crop', tag: 'nature'),
    ImageItem(id: '5', imageUrl: 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?q=80&w=2940&auto=format&fit=crop', tag: 'travel'),
    ImageItem(id: '6', imageUrl: 'https://images.unsplash.com/photo-1487958449943-2429e8be8625?q=80&w=2940&auto=format&fit=crop', tag: 'architecture'),
  ];

  List<ImageItem> get images => _images;

  void toggleFavorite(String id) {
    final image = _images.firstWhere((img) => img.id == id);
    image.isFavorite = !image.isFavorite;
    notifyListeners();
  }
}
