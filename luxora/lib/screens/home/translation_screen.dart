import 'dart:io';
import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../services/translation_service.dart';
import '../../widgets/app_background.dart';
import 'gallery_store.dart';

class TranslationScreen extends StatefulWidget {
  final File imageFile;

  final String? savedTranslation;
  final String? galleryEntryId;
  final String initialLanguage;

  const TranslationScreen({
    super.key,
    required this.imageFile,
    this.savedTranslation,
    this.galleryEntryId,
    this.initialLanguage = 'English',
  });

  @override
  State<TranslationScreen> createState() => _TranslationScreenState();
}

class _TranslationScreenState extends State<TranslationScreen> {
  final _service = const TranslationService();

  List<String> _objects = [];
  String? _story;

  bool _isLoading = false;
  String? _error;
  bool _isSaved = false;

  bool get _openedFromGallery => widget.galleryEntryId != null;

  @override
  void initState() {
    super.initState();
    _isSaved = GalleryStore.isSaved(widget.imageFile.path);

    if (widget.savedTranslation != null) {
      _story = widget.savedTranslation;
    } else {
      _analyzeImage();
    }
  }

  // =========================
  // 🔥 AI CALL (IMPROVED)
  // =========================
  Future<void> _analyzeImage() async {
    setState(() {
      _isLoading = true;
      _error = null;
      _objects = [];
      _story = null;
    });

    try {
      final result = await _service.uploadTranslation(
        imageFile: widget.imageFile,
      );

      if (!mounted) return;

      final objects = result['objects'];

      setState(() {
        _objects = (objects is List)
            ? List<String>.from(objects.map((e) => e.toString()))
            : [];

        _story = result['translation']?.toString() ?? 'No story generated';
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString();
      });
    } finally {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });
    }
  }

  // =========================
  // Save
  // =========================
  void _save() {
    if (_story == null || _story!.isEmpty) return;

    GalleryStore.save(
      imagePath: widget.imageFile.path,
      translation: _story!,
      language: 'AI Story',
    );

    setState(() => _isSaved = true);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Saved to gallery')),
    );
  }

  // =========================
  // Delete
  // =========================
  void _delete() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete scan?'),
        content: const Text('This will remove this analysis.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);

              if (widget.galleryEntryId != null) {
                GalleryStore.removeById(widget.galleryEntryId!);
              }

              Navigator.pop(context);
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // UI
  // =========================
  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Column(
        children: [

          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 12, 10),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  onPressed: () => Navigator.pop(context),
                ),
                const Expanded(
                  child: Text(
                    'AI Analysis',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 40),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.file(
                      widget.imageFile,
                      height: 260,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(height: 20),

                  if (_isLoading)
                    const Center(
                      child: Column(
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 10),
                          Text("Detecting figures & generating story..."),
                        ],
                      ),
                    )

                  else if (_error != null)
                    Column(
                      children: [
                        Text(
                          _error!,
                          style: const TextStyle(color: Colors.red),
                        ),
                        TextButton(
                          onPressed: _analyzeImage,
                          child: const Text("Retry"),
                        ),
                      ],
                    )

                  else if (_story != null)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        if (_objects.isNotEmpty) ...[
                          const Text(
                            "Detected Figures",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),

                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _objects.map((obj) {
                              return Chip(
                                label: Text(obj),
                                backgroundColor:
                                    AppColors.primary.withOpacity(0.15),
                              );
                            }).toList(),
                          ),

                          const SizedBox(height: 20),
                        ],

                        const Text(
                          "Story",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          _story!,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.5,
                          ),
                        ),
                      ],
                    )

                  else
                    const Text("No result"),
                ],
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _openedFromGallery ? _delete : _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary.withOpacity(0.15),
                    foregroundColor: AppColors.primary,
                  ),
                  child: Icon(
                    _openedFromGallery
                        ? Icons.delete
                        : (_isSaved
                            ? Icons.favorite
                            : Icons.favorite_border),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}