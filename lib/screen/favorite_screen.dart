// screen/favorite_screen.dart
import 'package:flutter/material.dart';
import '../models/space_news_model.dart';
import '../services/storage_service.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final StorageService _storageService = StorageService();
  List<SpaceNews> _favorites = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  void _loadFavorites() async {
    final data = await _storageService.getFavorites();
    setState(() => _favorites = data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF151517),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text("Saved News"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: _favorites.length,
        itemBuilder: (context, index) {
          final news = _favorites[index];
          return Dismissible(
            key: Key(news.id.toString()),
            onDismissed: (_) async {
              await _storageService.toggleFavorite(news);
              setState(() => _favorites.removeAt(index));
            },
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            child: Card(
              color: const Color(0xFF2B2B2B),
              margin: const EdgeInsets.only(bottom: 15),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    news.imageUrl,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(
                  news.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  news.newsSite,
                  style: const TextStyle(color: Colors.grey),
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(news: news),
                  ),
                ).then((_) => _loadFavorites()),
              ),
            ),
          );
        },
      ),
    );
  }
}
