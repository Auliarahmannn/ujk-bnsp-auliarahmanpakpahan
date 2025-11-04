import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  // Simpan daftar favorit
  static Future<void> saveFavorit(List<String> favorit) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorit', favorit);
  }

  // Ambil daftar favorit
  static Future<List<String>> getFavorit() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList('favorit') ?? [];
  }

  // Hapus semua favorit (opsional)
  static Future<void> clearFavorit() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('favorit');
  }
}
