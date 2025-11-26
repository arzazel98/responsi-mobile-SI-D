// services/storage_service.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/space_news_model.dart'; // Import model baru

class StorageService {
  static const String keyFavorite = 'favorite_news'; // Ganti key
  static const String keyUsername = 'user_username';
  static const String keyPassword = 'user_password';
  static const String keySession = 'is_logged_in';

  // --- Logic Favorite Space News ---

  Future<List<SpaceNews>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final String? dataString = prefs.getString(keyFavorite);

    if (dataString != null) {
      final List<dynamic> jsonList = jsonDecode(dataString);
      return jsonList.map((json) => SpaceNews.fromJson(json)).toList();
    }
    return [];
  }

  Future<bool> isFavorite(SpaceNews item) async {
    final list = await getFavorites();
    return list.any((element) => element.id == item.id);
  }

  Future<void> toggleFavorite(SpaceNews item) async {
    final prefs = await SharedPreferences.getInstance();
    final list = await getFavorites();

    final index = list.indexWhere((element) => element.id == item.id);

    if (index != -1) {
      list.removeAt(index);
    } else {
      list.add(item);
    }

    final String encodedData = jsonEncode(list.map((e) => e.toJson()).toList());
    await prefs.setString(keyFavorite, encodedData);
  }

  // --- Auth Logic (Sama seperti sebelumnya) ---
  Future<bool> registerUser(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey(keyUsername)) return false;
    await prefs.setString(keyUsername, username);
    await prefs.setString(keyPassword, password);
    return true;
  }

  Future<bool> loginUser(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final savedUsername = prefs.getString(keyUsername);
    final savedPassword = prefs.getString(keyPassword);
    if (username == savedUsername && password == savedPassword) {
      await setLoginStatus(true);
      return true;
    }
    return false;
  }

  Future<bool> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keySession) ?? false;
  }

  Future<void> setLoginStatus(bool status) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(keySession, status);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(keySession);
  }
}
