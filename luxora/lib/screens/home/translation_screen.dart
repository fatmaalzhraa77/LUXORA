import 'dart:io';
import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../services/translation_service.dart';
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
  final _translationService = const TranslationService();
  static const bool _useMockTranslations = false;

  static const Map<String, String> _mockTranslations = {
    'English':
        'This appears to be an ancient Egyptian inscription describing an offering to a temple deity. The text likely refers to blessings, protection, and prosperity.',
    'Arabic':
        'يبدو أن هذا نقش مصري قديم يصف تقدمة لإله في المعبد. يشير النص غالبًا إلى البركة والحماية والازدهار.',
    'French':
        "Cela semble etre une inscription egyptienne ancienne decrivant une offrande a une divinite du temple. Le texte evoque probablement la benediction, la protection et la prosperite.",
    'German':
        'Dies scheint eine altagyptische Inschrift zu sein, die eine Opfergabe an eine Tempelgottheit beschreibt. Der Text verweist wahrscheinlich auf Segen, Schutz und Wohlstand.',
    'Spanish':
        'Esto parece ser una inscripcion del antiguo Egipto que describe una ofrenda a una deidad del templo. El texto probablemente habla de bendicion, proteccion y prosperidad.',
    'Italian':
        "Sembra un'iscrizione dell'antico Egitto che descrive un'offerta a una divinita del tempio. Il testo parla probabilmente di benedizione, protezione e prosperita.",
    'Portuguese':
        'Isto parece ser uma inscricao egipcia antiga descrevendo uma oferenda a uma divindade do templo. O texto provavelmente menciona bencao, protecao e prosperidade.',
    'Russian':
        'Похоже, это древнеегипетская надпись, описывающая подношение храмовому божеству. Текст, вероятно, говорит о благословении, защите и процветании.',
    'Chinese': '这看起来是一段古埃及铭文，描述向神庙神祇献祭。内容可能与祝福、保护和繁荣有关。',
    'Japanese':
        'これは、神殿の神へ捧げ物をする内容を示した古代エジプトの碑文のようです。文面は祝福、守護、繁栄に関するものと考えられます。',
  };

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

  // ── Temporary static translation (until backend/model wiring) ──
  Future<void> _translate() async {
    setState(() {
      _isLoading = true;
      _error = null;
      _translation = null;
    });

    try {
      if (_useMockTranslations) {
        await Future<void>.delayed(const Duration(milliseconds: 600));
        final text =
            _mockTranslations[_selectedLanguage] ??
            _mockTranslations['English']!;
        setState(() => _translation = text);
      } else {
        final translatedText = await _translationService.uploadTranslation(
          imageFile: widget.imageFile,
          translatedText:
              _mockTranslations[_selectedLanguage] ?? _mockTranslations['English']!,
          originalText: 'Source ancient text image scan.',
        );
        setState(() => _translation = translatedText);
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
                        color: AppColors.primary.withValues(alpha: 0.6),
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
                    backgroundColor: AppColors.primary.withValues(alpha: 0.12),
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
