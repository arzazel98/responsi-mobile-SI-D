// models/space_news_model.dart
class SpaceNews {
  final int id;
  final String title;
  final String imageUrl;
  final String newsSite; // Sumber berita (NASA, SpaceNews, dll)
  final String summary;
  final String publishedAt;
  final String url; // Link baca selengkapnya

  SpaceNews({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.newsSite,
    required this.summary,
    required this.publishedAt,
    required this.url,
  });

  factory SpaceNews.fromJson(Map<String, dynamic> json) {
    return SpaceNews(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'No Title',
      // API Spaceflight kadang null gambarnya, kasih placeholder
      imageUrl: json['image_url'] ?? 'https://via.placeholder.com/300',
      newsSite: json['news_site'] ?? 'General',
      summary: json['summary'] ?? 'No summary available.',
      publishedAt: json['published_at'] ?? '-',
      url: json['url'] ?? '',
    );
  }

  // Untuk simpan ke Local Storage (Favorite)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'image_url': imageUrl,
      'news_site': newsSite,
      'summary': summary,
      'published_at': publishedAt,
      'url': url,
    };
  }
}
