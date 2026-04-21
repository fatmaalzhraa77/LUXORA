import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/admin_data_store.dart';
import '../../widgets/app_background.dart';
import 'details_screen.dart';

class LandmarksAdminScreen extends StatelessWidget {
  const LandmarksAdminScreen({super.key});

  void _showLandmarkEditor(BuildContext context, Landmark? existing) {
    final isNew = existing == null;
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    final latCtrl = TextEditingController(
      text: existing != null ? '${existing.lat}' : '',
    );
    final lngCtrl = TextEditingController(
      text: existing != null ? '${existing.lng}' : '',
    );
    final photoCtrl = TextEditingController(text: existing?.photoUrl ?? '');

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  isNew ? 'Add landmark' : 'Edit landmark',
                  style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descCtrl,
                  decoration: const InputDecoration(labelText: 'Description'),
                  maxLines: 3,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: latCtrl,
                        decoration: const InputDecoration(labelText: 'Latitude'),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: lngCtrl,
                        decoration: const InputDecoration(labelText: 'Longitude'),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: photoCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Photo URL',
                    hintText: 'https://...',
                  ),
                  keyboardType: TextInputType.url,
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () {
                    final name = nameCtrl.text.trim();
                    final desc = descCtrl.text.trim();
                    final photo = photoCtrl.text.trim();
                    final lat = double.tryParse(latCtrl.text.trim());
                    final lng = double.tryParse(lngCtrl.text.trim());
                    if (name.isEmpty || lat == null || lng == null || photo.isEmpty) {
                      return;
                    }
                    final store = context.read<AdminDataStore>();
                    if (isNew) {
                      store.addLandmark(
                        name: name,
                        description: desc,
                        lat: lat,
                        lng: lng,
                        photoUrl: photo,
                      );
                    } else {
                      store.updateLandmark(
                        existing,
                        name: name,
                        description: desc,
                        lat: lat,
                        lng: lng,
                        photoUrl: photo,
                      );
                    }
                    Navigator.pop(ctx);
                  },
                  child: Text(isNew ? 'Add landmark' : 'Save changes'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _confirmDelete(BuildContext context, Landmark lm) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete landmark'),
        content: Text('Remove "${lm.name}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      context.read<AdminDataStore>().deleteLandmark(lm);
    }
  }

  List<List<Landmark>> _pairs(List<Landmark> items) {
    final out = <List<Landmark>>[];
    for (var i = 0; i < items.length; i += 2) {
      if (i + 1 < items.length) {
        out.add([items[i], items[i + 1]]);
      } else {
        out.add([items[i]]);
      }
    }
    return out;
  }

  String _subtitle(Landmark lm) {
    final d = lm.description.trim();
    if (d.isEmpty) {
      return '${lm.lat.toStringAsFixed(4)}, ${lm.lng.toStringAsFixed(4)}';
    }
    final line = d.split(RegExp(r'\s+')).take(8).join(' ');
    return line.length < d.length ? '$line…' : line;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenHeight = MediaQuery.of(context).size.height;

    return AppBackground(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Consumer<AdminDataStore>(
                builder: (context, store, _) {
                  final items = store.landmarks;
                  final bottomInset =
                      MediaQuery.of(context).padding.bottom + kBottomNavigationBarHeight;
                  return SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(16, 12, 16, 12 + bottomInset),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Image.asset(
                              'assets/images/logo_trans.png',
                              height: screenHeight * 0.14,
                              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Text(
                                  'Landmarks',
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Text(
                                'Add',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.primary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              IconButton(
                                onPressed: () => _showLandmarkEditor(context, null),
                                icon: Icon(Icons.add_location_alt_outlined, color: theme.colorScheme.primary),
                                tooltip: 'Add landmark',
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          if (items.isEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 24),
                              child: Center(
                                child: Text(
                                  'No landmarks yet. Tap Add to create one.',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            )
                          else
                            ..._pairs(items).map((pair) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 14),
                                child: _landmarksRow(
                                  context,
                                  pair,
                                  screenHeight,
                                  onOpen: (lm) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => DetailsPage.fromLandmark(lm),
                                      ),
                                    );
                                  },
                                  onEdit: (lm) => _showLandmarkEditor(context, lm),
                                  onDelete: (lm) => _confirmDelete(context, lm),
                                ),
                              );
                            }),
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _landmarksRow(
    BuildContext context,
    List<Landmark> pair,
    double screenHeight, {
    required void Function(Landmark) onOpen,
    required void Function(Landmark) onEdit,
    required void Function(Landmark) onDelete,
  }) {
    if (pair.length == 2) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _exploreStyleLandmarkCard(
              context,
              pair[0],
              screenHeight,
              onOpen: () => onOpen(pair[0]),
              onEdit: () => onEdit(pair[0]),
              onDelete: () => onDelete(pair[0]),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: _exploreStyleLandmarkCard(
              context,
              pair[1],
              screenHeight,
              onOpen: () => onOpen(pair[1]),
              onEdit: () => onEdit(pair[1]),
              onDelete: () => onDelete(pair[1]),
            ),
          ),
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _exploreStyleLandmarkCard(
            context,
            pair[0],
            screenHeight,
            onOpen: () => onOpen(pair[0]),
            onEdit: () => onEdit(pair[0]),
            onDelete: () => onDelete(pair[0]),
          ),
        ),
        const SizedBox(width: 14),
        const Expanded(child: SizedBox()),
      ],
    );
  }

  Widget _exploreStyleLandmarkCard(
    BuildContext context,
    Landmark lm,
    double screenHeight, {
    required VoidCallback onOpen,
    required VoidCallback onEdit,
    required VoidCallback onDelete,
  }) {
    final theme = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onOpen,
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: theme.colorScheme.shadow.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                  child: _LandmarkImage(url: lm.photoUrl, height: screenHeight * 0.17),
                ),
                Positioned(
                  top: 4,
                  right: 4,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Material(
                        color: theme.colorScheme.surface.withValues(alpha: 0.92),
                        shape: const CircleBorder(),
                        clipBehavior: Clip.antiAlias,
                        child: IconButton(
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                          icon: Icon(Icons.edit_outlined, size: 18, color: theme.colorScheme.primary),
                          onPressed: onEdit,
                          tooltip: 'Edit',
                        ),
                      ),
                      const SizedBox(width: 4),
                      Material(
                        color: theme.colorScheme.surface.withValues(alpha: 0.92),
                        shape: const CircleBorder(),
                        clipBehavior: Clip.antiAlias,
                        child: IconButton(
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                          icon: Icon(Icons.delete_outline, size: 20, color: theme.colorScheme.error),
                          onPressed: onDelete,
                          tooltip: 'Delete',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lm.name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _subtitle(lm),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LandmarkImage extends StatelessWidget {
  const _LandmarkImage({required this.url, required this.height});

  final String url;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (url.startsWith('http')) {
      return Image.network(
        url,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          height: height,
          color: theme.colorScheme.surfaceContainerHighest,
          alignment: Alignment.center,
          child: const Icon(Icons.broken_image_outlined),
        ),
      );
    }
    return Image.asset(
      url,
      height: height,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(
        height: height,
        color: theme.colorScheme.surfaceContainerHighest,
        alignment: Alignment.center,
        child: const Icon(Icons.image_not_supported_outlined),
      ),
    );
  }
}
