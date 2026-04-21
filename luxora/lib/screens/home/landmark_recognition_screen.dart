import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../widgets/app_background.dart';
import '../../services/model_service.dart';

class LandmarkRecognitionScreen extends StatefulWidget {
  final File imageFile;

  const LandmarkRecognitionScreen({super.key, required this.imageFile});

  @override
  State<LandmarkRecognitionScreen> createState() =>
      _LandmarkRecognitionScreenState();
}

class _LandmarkRecognitionScreenState
    extends State<LandmarkRecognitionScreen> {

  final ModelService _model = ModelService();

  bool _isLoading = true;
  String? _error;
  List<Map<String, dynamic>>? _results;

  final List<String> labels = [
    "Colossoi of Memnon",
    "Hatshepsut Temple",
    "Karnak_precinct_of_Amun-Ra",
    "luxor temple",
  ];

  @override
  void initState() {
    super.initState();
    _runModel();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Future<void> _runModel() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      await _model.loadModel();

      // ✅ ده already probabilities (فيه softmax من الموديل)
      final probs = await _model.runModel(widget.imageFile);

      if (kDebugMode) {
        debugPrint("FINAL PROBS (NO SOFTMAX AGAIN): $probs");
      }

      if (probs.length != labels.length) {
        throw Exception("Model output mismatch");
      }

      final indexed = probs.asMap().entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));

      final results = indexed.map((item) {
        return {
          "label": labels[item.key],
          "confidence": item.value,
        };
      }).toList();

      if (!mounted) return;

      setState(() {
        _results = results;
      });

    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = "Model error: ${e.toString()}";
      });
    } finally {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });
    }
  }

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
                const Expanded(
                  child: Text(
                    'Landmark Recognition',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                      fontSize: 22,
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

                  if (_isLoading)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 42),
                        child: Column(
                          children: [
                            CircularProgressIndicator(color: AppColors.primary),
                            SizedBox(height: 14),
                            Text(
                              'Recognizing landmark...',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    )
                  else if (_error != null)
                    _ErrorCard(message: _error!, onRetry: _runModel)
                  else if (_results != null)
                    _ResultCard(results: _results!)
                  else
                    const Text("No result"),

                  const SizedBox(height: 26),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton.icon(
                      onPressed: _runModel,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text(
                        'Scan Again',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  final List<Map<String, dynamic>> results;

  const _ResultCard({required this.results});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: results.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;

          final confidence =
              (item["confidence"] * 100).toStringAsFixed(2);

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Text(
              "${item["label"]} ($confidence%)",
              style: TextStyle(
                fontSize: index == 0 ? 22 : 18,
                fontWeight:
                    index == 0 ? FontWeight.w900 : FontWeight.w600,
                color: index == 0 ? Colors.green : Colors.black,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorCard({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(message, style: const TextStyle(color: Colors.red)),
        TextButton(onPressed: onRetry, child: const Text("Retry")),
      ],
    );
  }
}