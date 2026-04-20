import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/agent_debug_log.dart';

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

  static const String _prefsKey = 'gallery_entries_v1';

  static Future<void> init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getStringList(_prefsKey) ?? const <String>[];
      final loaded = <GalleryEntry>[];
      for (final item in raw) {
        final decoded = jsonDecode(item);
        if (decoded is! Map) continue;
        final createdRaw = decoded['createdAt'];
        final createdMs = createdRaw is int ? createdRaw : int.tryParse('$createdRaw');
        loaded.add(
          GalleryEntry(
            id: decoded['id']?.toString() ?? '',
            imagePath: decoded['imagePath']?.toString() ?? '',
            title: decoded['title']?.toString() ?? '',
            translation: decoded['translation']?.toString() ?? '',
            language: decoded['language']?.toString() ?? '',
            createdAt: DateTime.fromMillisecondsSinceEpoch(createdMs ?? 0),
          ),
        );
      }
      entries.value = loaded;

      // #region agent log
      AgentDebugLog.log(
        runId: 'pre-fix',
        hypothesisId: 'E',
        location: 'gallery_store.dart:init',
        message: 'GalleryStore init loaded',
        data: <String, Object?>{'loadedCount': loaded.length},
      );
      // #endregion
    } catch (e) {
      // #region agent log
      AgentDebugLog.log(
        runId: 'pre-fix',
        hypothesisId: 'E',
        location: 'gallery_store.dart:init:error',
        message: 'GalleryStore init failed',
        data: <String, Object?>{'error': e.toString()},
      );
      // #endregion
    }
  }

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
    _persistAsync();
    // #region agent log
    AgentDebugLog.log(
      runId: 'pre-fix',
      hypothesisId: 'E',
      location: 'gallery_store.dart:save',
      message: 'GalleryStore saved entry',
      data: <String, Object?>{'count': entries.value.length},
    );
    // #endregion
    return entry;
  }

  static void removeById(String id) {
    entries.value = entries.value.where((entry) => entry.id != id).toList();
    _persistAsync();
    // #region agent log
    AgentDebugLog.log(
      runId: 'pre-fix',
      hypothesisId: 'E',
      location: 'gallery_store.dart:removeById',
      message: 'GalleryStore removed entry',
      data: <String, Object?>{'count': entries.value.length},
    );
    // #endregion
  }

  static void _persistAsync() {
    Future<void>(() async {
      try {
        final prefs = await SharedPreferences.getInstance();
        final list = entries.value
            .map(
              (e) => jsonEncode(<String, Object?>{
                'id': e.id,
                'imagePath': e.imagePath,
                'title': e.title,
                'translation': e.translation,
                'language': e.language,
                'createdAt': e.createdAt.millisecondsSinceEpoch,
              }),
            )
            .toList(growable: false);
        await prefs.setStringList(_prefsKey, list);
      } catch (_) {}
    });
  }
}
