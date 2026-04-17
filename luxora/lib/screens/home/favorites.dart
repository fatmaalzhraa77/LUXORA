import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../home/explore_screen.dart';

List<Place> favoritePlaces = [];

/// 💾 حفظ البيانات
Future<void> saveFavorites() async {
  final prefs = await SharedPreferences.getInstance();

  List<String> data = favoritePlaces.map((place) {
    return jsonEncode({
      "title": place.title,
      "subtitle": place.subtitle,
      "image": place.image,
      "lat": place.lat,
      "lng": place.lng,
    });
  }).toList();

  await prefs.setStringList("favorites", data);
}

/// 🔥 تحميل البيانات (مهم)
Future<void> loadFavorites() async {
  final prefs = await SharedPreferences.getInstance();

  final data = prefs.getStringList("favorites");

  if (data != null) {
    favoritePlaces = data.map((item) {
      final decoded = jsonDecode(item);
      return Place(
        title: decoded["title"],
        subtitle: decoded["subtitle"],
        image: decoded["image"],
        lat: decoded["lat"],
        lng: decoded["lng"],
      );
    }).toList();
  }
}