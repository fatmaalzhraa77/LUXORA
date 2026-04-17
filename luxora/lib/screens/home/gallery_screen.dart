import 'package:flutter/material.dart';
import '../../widgets/app_background.dart';
import '../../core/app_colors.dart';
import 'dart:io';
import 'gallery_store.dart';
import 'translation_screen.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: ValueListenableBuilder<List<GalleryEntry>>(
        valueListenable: GalleryStore.entries,
        builder: (context, entries, _) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const SizedBox(height: 10),
                const Text(
                  'Gallery',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 14),
                Column(
                  children: const [
                    CircleAvatar(
                      radius: 36,
                      backgroundColor: Color(0x332F5DFF),
                      child: Icon(
                        Icons.person_rounded,
                        color: AppColors.primary,
                        size: 48,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Lucas Scott',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      '@lucasscott3',
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: entries.isEmpty
                      ? Center(
                          child: Text(
                            'No saved murals yet.\nTap the heart on Scan to save one.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 14,
                            ),
                          ),
                        )
                      : ListView.separated(
                          itemCount: entries.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final entry = entries[index];
                            return _GalleryCard(entry: entry);
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _GalleryCard extends StatelessWidget {
  final GalleryEntry entry;

  const _GalleryCard({required this.entry});

  @override
  Widget build(BuildContext context) {
    final imageFile = File(entry.imagePath);

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        if (!imageFile.existsSync()) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Image file was not found on device')),
          );
          return;
        }

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TranslationScreen(
              imageFile: imageFile,
              savedTranslation: entry.translation,
              galleryEntryId: entry.id,
              initialLanguage: entry.language,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color(0x66DDE2FF),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: imageFile.existsSync()
                  ? Image.file(
                      imageFile,
                      width: 62,
                      height: 62,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      width: 62,
                      height: 62,
                      color: Colors.grey.shade200,
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        color: Colors.grey.shade500,
                      ),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.title,
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    entry.translation.replaceAll('\n', ' '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.black54, fontSize: 14),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.grey.shade500,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
