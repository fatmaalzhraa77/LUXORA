import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../core/app_colors.dart';
import '../../widgets/app_background.dart';
import 'gallery_store.dart';

class TranslationScreen extends StatefulWidget {
  final File imageFile;

  /// Pass [savedTranslation] when opening from Gallery (already translated).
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
  // ── State ────────────────────────────────────────────────────
  String _selectedLanguage = 'English';
  String? _translation;
  bool _isLoading = false;
  String? _error;
  bool _isSaved = false;

  final List<String> _languages = [
    'English',
    'Arabic',
    'French',
    'German',
    'Spanish',
    'Italian',
    'Portuguese',
    'Russian',
    'Chinese',
    'Japanese',
  ];

  // ── Lifecycle ────────────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    _selectedLanguage = widget.initialLanguage;
    _isSaved = GalleryStore.isSaved(widget.imageFile.path);
    if (widget.savedTranslation != null) {
      _translation = widget.savedTranslation;
    } else {
      _translate();
    }
  }

  // ── Translation via Claude API ───────────────────────────────
  Future<void> _translate() async {
    setState(() {
      _isLoading = true;
      _error = null;
      _translation = null;
    });

    try {
      final bytes = await widget.imageFile.readAsBytes();
      final base64Image = base64Encode(bytes);

      final response = await http.post(
        Uri.parse('https://api.anthropic.com/v1/messages'),
        headers: {
          'Content-Type': 'application/json',
          'x-api-key': 'YOUR_API_KEY_HERE', // 🔑 Replace with your key
          'anthropic-version': '2023-06-01',
        },
        body: jsonEncode({
          'model': 'claude-opus-4-5',
          'max_tokens': 1024,
          'messages': [
            {
              'role': 'user',
              'content': [
                {
                  'type': 'image',
                  'source': {
                    'type': 'base64',
                    'media_type': 'image/jpeg',
                    'data': base64Image,
                  },
                },
                {
                  'type': 'text',
                  'text':
                      'This image contains ancient Egyptian hieroglyphics or ancient text. '
                      'Please translate and interpret the text into $_selectedLanguage. '
                      'Provide a clear, readable translation with brief historical context if helpful. '
                      'If the image does not contain recognisable ancient text, describe what you see instead.',
                },
              ],
            },
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content = data['content'] as List;
        final text = content
            .where((b) => b['type'] == 'text')
            .map((b) => b['text'] as String)
            .join('\n');

        setState(() => _translation = text);
      } else {
        setState(() => _error = 'Translation failed (${response.statusCode})');
      }
    } catch (e) {
      setState(() => _error = 'Error: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // ── Language dropdown handler ────────────────────────────────
  void _onLanguageChanged(String? lang) {
    if (lang == null || lang == _selectedLanguage) return;
    setState(() => _selectedLanguage = lang);
    if (widget.savedTranslation == null) {
      _translate();
    }
  }

  bool get _openedFromGallery => widget.galleryEntryId != null;

  void _saveToGallery() {
    if (_translation == null || _translation!.trim().isEmpty) return;

    GalleryStore.save(
      imagePath: widget.imageFile.path,
      translation: _translation!,
      language: _selectedLanguage,
    );

    setState(() => _isSaved = true);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Saved to gallery')));
  }

  // ── Delete confirmation ──────────────────────────────────────
  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete scan?'),
        content: const Text(
          'This will remove the image and its translation from your gallery.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // close dialog
              if (widget.galleryEntryId != null) {
                GalleryStore.removeById(widget.galleryEntryId!);
              }
              Navigator.pop(context); // go back to previous screen
            },
            child: Text('Delete', style: TextStyle(color: Colors.red.shade600)),
          ),
        ],
      ),
    );
  }

  // ── UI ───────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 12, 10),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: AppColors.primary,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
                Expanded(
                  child: Text(
                    _openedFromGallery ? 'Gallery' : 'Scan',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                      fontSize: 24,
                    ),
                  ),
                ),
                const SizedBox(width: 40),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.file(
                      widget.imageFile,
                      width: double.infinity,
                      height: 260,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Language',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppColors.primary.withOpacity(0.6),
                        width: 1.5,
                      ),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedLanguage,
                        isExpanded: true,
                        icon: const Icon(
                          Icons.keyboard_arrow_up_rounded,
                          color: AppColors.primary,
                        ),
                        items: _languages
                            .map(
                              (lang) => DropdownMenuItem(
                                value: lang,
                                child: Text(
                                  lang,
                                  style: const TextStyle(fontSize: 15),
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: _onLanguageChanged,
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'Info',
                    style: TextStyle(
                      fontSize: 52,
                      height: 0.9,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (_isLoading)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 40),
                        child: Column(
                          children: [
                            CircularProgressIndicator(color: AppColors.primary),
                            SizedBox(height: 16),
                            Text(
                              'Translating…',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    )
                  else if (_error != null)
                    _ErrorCard(message: _error!, onRetry: _translate)
                  else if (_translation != null)
                    Text(
                      _translation!,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.45,
                        color: Colors.black87,
                      ),
                    )
                  else
                    const Text(
                      'No translation available.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _openedFromGallery
                      ? _confirmDelete
                      : _saveToGallery,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary.withOpacity(0.12),
                    foregroundColor: AppColors.primary,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Icon(
                    _openedFromGallery
                        ? Icons.delete_outline_rounded
                        : (_isSaved
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded),
                    size: 26,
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

// ── Error card helper ────────────────────────────────────────────
class _ErrorCard extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorCard({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message,
            style: TextStyle(color: Colors.red.shade700, fontSize: 14),
          ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Retry'),
            style: TextButton.styleFrom(foregroundColor: AppColors.primary),
          ),
        ],
      ),
    );
  }
}
