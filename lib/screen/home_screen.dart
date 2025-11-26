// screen/home_screen.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'favorite_screen.dart';
import 'news_list_content.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  String _username = "";

  @override
  void initState() {
    super.initState();
    _loadUsername();
  }

  // Mengambil username yang disimpan saat login tadi
  void _loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _username = prefs.getString('username') ?? "User";
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Fitur Logout
  void _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // Hapus sesi login
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (c) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const HomeTabContent(), // Halaman Utama (Isinya Tab Menu)
      const FavoriteScreen(), // Halaman Favorite
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF151517),
      appBar: AppBar(
        backgroundColor: const Color(
          0xFF1F1F1F,
        ), // Sedikit beda warna biar AppBar tegas
        elevation: 0,
        // JUDUL DINAMIS SESUAI SOAL
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Selamat datang,",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            Text(
              _username,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: _logout,
            icon: const Icon(Icons.logout, color: Colors.redAccent),
            tooltip: "Logout",
          ),
        ],
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1F1F1F),
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: const Color(0xFF6C63FF),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
        ],
      ),
    );
  }
}

// Widget Terpisah untuk TabBar (Articles, Blogs, Reports)
class HomeTabContent extends StatelessWidget {
  const HomeTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // Jumlah Tab ada 3
      child: Column(
        children: [
          Container(
            color: const Color(0xFF1F1F1F),
            child: const TabBar(
              labelColor: Color(0xFF6C63FF),
              unselectedLabelColor: Colors.grey,
              indicatorColor: Color(0xFF6C63FF),
              tabs: [
                Tab(text: "Articles"), // Tab 1
                Tab(text: "Blogs"), // Tab 2
                Tab(text: "Reports"), // Tab 3
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                // Memanggil endpoint API yang berbeda untuk setiap Tab
                NewsListContent(endpoint: 'articles'),
                NewsListContent(endpoint: 'blogs'),
                NewsListContent(endpoint: 'reports'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
