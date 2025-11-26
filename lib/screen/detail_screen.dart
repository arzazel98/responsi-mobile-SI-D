// screen/detail_screen.dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Import Wajib
import '../models/space_news_model.dart';
import '../services/storage_service.dart';

class DetailScreen extends StatefulWidget {
  final SpaceNews news;
  const DetailScreen({super.key, required this.news});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final StorageService _storageService = StorageService();
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  void _checkFavorite() async {
    bool status = await _storageService.isFavorite(widget.news);
    setState(() => isFavorite = status);
  }

  // --- FUNGSI UNTUK MEMBUKA WEB ---
  Future<void> _launchURL() async {
    final Uri url = Uri.parse(widget.news.url);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      // Jika gagal buka, tampilkan error (opsional)
      debugPrint('Could not launch $url');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Gagal membuka link berita")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF151517), // Tema Gelap
      appBar: AppBar(
        title: const Text("Detail Page"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          // Tombol Favorite di AppBar (Opsional, bisa juga di bawah)
          IconButton(
            onPressed: () async {
              await _storageService.toggleFavorite(widget.news);
              setState(() => isFavorite = !isFavorite);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      isFavorite
                          ? "Saved to favorites"
                          : "Removed from favorites",
                    ),
                  ),
                );
              }
            },
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.white,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Berita
            Image.network(
              widget.news.imageUrl,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              errorBuilder: (ctx, error, stackTrace) => Container(
                height: 250,
                color: Colors.grey,
                child: const Icon(Icons.broken_image),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul Artikel
                  Text(
                    widget.news.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Sumber & Tanggal
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blueAccent.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          widget.news.newsSite,
                          style: const TextStyle(
                            color: Colors.blueAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        widget.news.publishedAt.substring(
                          0,
                          10,
                        ), // Ambil tanggal saja
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Isi Berita (Summary)
                  const Text(
                    "Summary", // Label opsional, bisa dihapus
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.news.summary,
                    style: const TextStyle(
                      color: Colors.white70,
                      height: 1.5,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.justify,
                  ),

                  // Spacer agar text tidak tertutup tombol di bawah
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
      ),

      // TOMBOL READ MORE (Floating Button)
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _launchURL, // Panggil fungsi buka web
        label: const Text("Read more.."),
        icon: const Icon(Icons.launch),
        backgroundColor: const Color(0xFF6C63FF), // Warna Ungu/Biru sesuai tema
        foregroundColor: Colors.white,
      ),
    );
  }
}
