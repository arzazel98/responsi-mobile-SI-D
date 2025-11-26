// screen/news_list_content.dart
import 'package:flutter/material.dart';
import '../models/space_news_model.dart';
import '../services/api_service.dart';
import 'detail_screen.dart';

class NewsListContent extends StatefulWidget {
  final String endpoint; // Menerima 'articles', 'blogs', atau 'reports'
  const NewsListContent({super.key, required this.endpoint});

  @override
  State<NewsListContent> createState() => _NewsListContentState();
}

class _NewsListContentState extends State<NewsListContent> {
  late Future<List<SpaceNews>> _newsFuture;

  @override
  void initState() {
    super.initState();
    // Memanggil API sesuai endpoint yang diminta (articles/blogs/reports)
    _newsFuture = ApiService().fetchNews(widget.endpoint);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<SpaceNews>>(
      future: _newsFuture,
      builder: (context, snapshot) {
        // 1. Loading State
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        // 2. Error State
        else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        }
        // 3. Empty State
        else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("Tidak ada berita."));
        }

        // 4. Success State (Menampilkan Data)
        final newsList = snapshot.data!;
        return ListView.builder(
          itemCount: newsList.length,
          padding: const EdgeInsets.all(12),
          itemBuilder: (context, index) {
            final news = newsList[index];
            return Card(
              color: const Color(0xFF2B2B2B), // Warna kartu gelap
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(10),
                // Gambar Berita (Kiri)
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    news.imageUrl,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, err, stack) =>
                        const Icon(Icons.broken_image, color: Colors.grey),
                  ),
                ),
                // Judul Berita
                title: Text(
                  news.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                // Sumber & Tanggal
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    "${news.newsSite} • ${news.publishedAt.substring(0, 10)}",
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
                // Klik untuk ke Detail
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailScreen(news: news),
                    ),
                  );
                },
                // Icon Love Kecil di kanan (Opsional, sesuai gambar soal ada icon love)
                trailing: const Icon(
                  Icons.favorite_border,
                  color: Colors.grey,
                  size: 20,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
