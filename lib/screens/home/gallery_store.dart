import 'package:flutter/foundation.dart';

class GalleryEntry {
  final String id;
  final String imagePath;
  final String title;
  final String translation;
  final String language;
  final DateTime createdAt;

  const GalleryEntry({
    required this.id,
    required this.imagePath,
    required this.title,
    required this.translation,
    required this.language,
    required this.createdAt,
  });
}

class GalleryStore {
  GalleryStore._();

  static final ValueNotifier<List<GalleryEntry>> entries =
      ValueNotifier<List<GalleryEntry>>([]);

  static GalleryEntry? findByImagePath(String imagePath) {
    for (final entry in entries.value) {
      if (entry.imagePath == imagePath) return entry;
    }
    return null;
  }

  static bool isSaved(String imagePath) => findByImagePath(imagePath) != null;

  static GalleryEntry save({
    required String imagePath,
    required String translation,
    required String language,
  }) {
    final existing = findByImagePath(imagePath);
    if (existing != null) return existing;

    final nextIndex = entries.value.length + 1;
    final entry = GalleryEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      imagePath: imagePath,
      title: 'Mural $nextIndex',
      translation: translation,
      language: language,
      createdAt: DateTime.now(),
    );

    entries.value = [entry, ...entries.value];
    return entry;
  }

  static void removeById(String id) {
    entries.value = entries.value.where((entry) => entry.id != id).toList();
  }
}
