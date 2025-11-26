// main.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:responsi/screen/home_screen.dart';
import 'package:responsi/screen/login_screen.dart';
// Menggunakan relative path agar lebih aman
import 'services/storage_service.dart';

void main() {
  // Wajib ada untuk akses Shared Preferences sebelum aplikasi jalan
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Mengatur warna status bar transparan
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Space News App',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF151517),
        primaryColor: const Color(0xFF6C63FF),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      // Halaman awal dicek melalui AuthWrapper
      home: const AuthWrapper(),
    );
  }
}

// --- Auth Wrapper: Pengecek Status Login ---
class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  final StorageService _storageService = StorageService();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      // Memanggil fungsi cek status login dari StorageService
      future: _storageService.checkLoginStatus(),
      builder: (context, snapshot) {
        // 1. Jika sedang loading (menunggu hasil checkLoginStatus)
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Color(0xFF151517),
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // 2. Jika Error
        if (snapshot.hasError) {
          return const Scaffold(body: Center(child: Text("Terjadi Kesalahan")));
        }

        // 3. Jika Data == true (Sudah Login), ke Home [cite: 37]
        if (snapshot.hasData && snapshot.data == true) {
          return const HomeScreen();
        }
        return const LoginScreen();
      },
    );
  }
}
