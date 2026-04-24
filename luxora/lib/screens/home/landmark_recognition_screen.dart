import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';
import '../../core/app_colors.dart';
import '../../widgets/app_background.dart';

class LandmarkRecognitionScreen extends StatefulWidget {
  final File imageFile;

  const LandmarkRecognitionScreen({super.key, required this.imageFile});

  @override
  State<LandmarkRecognitionScreen> createState() =>
      _LandmarkRecognitionScreenState();
}

class _LandmarkRecognitionScreenState extends State<LandmarkRecognitionScreen> {
  bool _isLoading = true;
  String? _error;
  String? _topLandmark;
  List<_LandmarkScore> _predictions = [];
  bool _modelLoaded = false;
  bool _isRunningInference = false;
  int _inferenceRunId = 0;
  Interpreter? _interpreter;
  List<String> _labels = const [];

  @override
  void initState() {
    super.initState();
    _initRecognition(); // تحميل الموديل والبدء فوراً
  }

  Future<Float32List> _buildInputTensor({
    required String imagePath,
    required int inputHeight,
    required int inputWidth,
    required int inputChannels,
    required TensorType inputType,
  }) async {
    final bytes = await File(imagePath).readAsBytes();
    final decoded = img.decodeImage(bytes);
    if (decoded == null) {
      throw StateError('Unable to decode image.');
    }
    // "Exact model output" mode:
    // 1. Stretch/Resize directly (No crop) - matching Keras default training
    // 2. Feed raw 0..255 pixels (Model includes internal Rescaling(1./255))
    final baseImage = img.bakeOrientation(decoded);

    final resized = img.copyResize(
      baseImage,
      width: inputWidth,
      height: inputHeight,
      interpolation: img.Interpolation.linear,
    );

    final int pixelCount = inputHeight * inputWidth;
    final input = Float32List(pixelCount * inputChannels);

    int i = 0;
    for (int y = 0; y < inputHeight; y++) {
      for (int x = 0; x < inputWidth; x++) {
        final p = resized.getPixel(x, y);
        
        if (inputChannels == 1) {
          input[i++] = (0.299 * p.r + 0.587 * p.g + 0.114 * p.b).toDouble() / 255.0;
        } else {
          // Standard RGB [0, 1]
          input[i++] = p.r.toDouble() / 255.0;
          input[i++] = p.g.toDouble() / 255.0;
          input[i++] = p.b.toDouble() / 255.0;
        }
      }
    }
    return input;
  }

  List<double> _applySoftmax(List<double> scores) {
    // Check if it already looks like softmax (sum approx 1.0)
    double sum = scores.reduce((a, b) => a + b);
    if ((sum - 1.0).abs() < 0.1) return scores;

    // Apply Softmax to convert logits to probabilities
    double maxVal = scores.reduce(math.max);
    List<double> expScores = scores.map((x) => math.exp(x - maxVal)).toList();
    double sumExp = expScores.reduce((a, b) => a + b);
    return expScores.map((x) => x / sumExp).toList();
  }

  List<_LandmarkScore> _topKFromScores(List<double> rawScores, {required int k}) {
    final scores = _applySoftmax(rawScores);
    debugPrint("SOFTMAX SCORES: $scores");
    debugPrint("Checking Labels: Model output count = ${scores.length}, Labels file count = ${_labels.length}");
    
    if (scores.length != _labels.length) {
      debugPrint("WARNING: Mismatch between model output classes and labels.txt count!");
    }

    final indexed = <(int, double)>[];
    for (int i = 0; i < scores.length; i++) {
      indexed.add((i, scores[i]));
    }
    indexed.sort((a, b) => b.$2.compareTo(a.$2));

    final take = math.min(k, indexed.length);
    final results = <_LandmarkScore>[];
    for (int j = 0; j < take; j++) {
      final (idx, score) = indexed[j];
      final name = (idx >= 0 && idx < _labels.length) ? _labels[idx] : 'Class $idx';
      // RAW SCORE: No clamping, no softmax.
      results.add(_LandmarkScore(name: name, confidence: score));
    }
    return results;
  }

  // NOTE: This model was trained as a closed-set classifier (4 classes) and
  // cannot truly output "Unknown" by itself. If you need Unknown, the correct
  // solution is training with an extra "Unknown/Other" class.

  void _setErrorSafely(int runId, String message) {
    if (!mounted || runId != _inferenceRunId) return;
    setState(() {
      _predictions = const [];
      _topLandmark = null;
      _error = message;
      _isLoading = false;
    });
  }

  // 1. تهيئة الموديل وتشغيله
  Future<void> _initRecognition() async {
    try {
      _interpreter ??= await (() async {
        try {
          // `tflite_flutter` typically expects the asset key without the leading `assets/`
          return await Interpreter.fromAsset('luxora_model.tflite');
        } catch (_) {
          // Fallback in case the asset key includes the directory in this project.
          return await Interpreter.fromAsset('assets/luxora_model.tflite');
        }
      })();

      if (_labels.isEmpty) {
        final raw = await rootBundle.loadString('assets/labels.txt');
        _labels = raw
            .split(RegExp(r'\r?\n'))
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList(growable: false);
      }

      _modelLoaded = true;
      debugPrint("TFLite interpreter ready. labels=${_labels.length}");

      // البدء في تحليل الصورة
      await _runInference();
    } catch (e) {
      _modelLoaded = false;
      if (!mounted) return;
      setState(() {
        _error = "Failed to load model: $e";
        _isLoading = false;
      });
    }
  }

  // 2. دالة تشغيل الموديل على الصورة (Inference)
  Future<void> _runInference() async {
    if (_isRunningInference) return;
    if (!_modelLoaded) {
      await _initRecognition();
      return;
    }

    final int runId = ++_inferenceRunId;
    _isRunningInference = true;
    if (mounted) {
      setState(() {
        _isLoading = true;
        _error = null;
      });
    }

    try {
      final interpreter = _interpreter;
      if (interpreter == null) {
        _setErrorSafely(runId, "Model is not initialized.");
        return;
      }

      final inputTensor = interpreter.getInputTensor(0);
      final inputShape = inputTensor.shape;
      final inputType = inputTensor.type;
      
      if (inputShape.length != 4 || inputShape.first != 1) {
        _setErrorSafely(runId, "Unsupported model input shape: $inputShape");
        return;
      }

      final int inputHeight = inputShape[1];
      final int inputWidth = inputShape[2];
      final int inputChannels = inputShape[3];

      final inputFloats = await _buildInputTensor(
        imagePath: widget.imageFile.path,
        inputHeight: inputHeight,
        inputWidth: inputWidth,
        inputChannels: inputChannels,
        inputType: inputType,
      );

      Object input;
      if (inputType == TensorType.uint8) {
        final u8 = Uint8List(inputFloats.length);
        for (int i = 0; i < inputFloats.length; i++) {
          u8[i] = inputFloats[i].round().clamp(0, 255);
        }
        input = u8.reshape([1, inputHeight, inputWidth, inputChannels]);
      } else {
        input = inputFloats.reshape([1, inputHeight, inputWidth, inputChannels]);
      }

      // 1. استخراج المخرجات الخام
      final outputTensor = interpreter.getOutputTensor(0);
      final outputShape = outputTensor.shape;
      final int classes = outputShape.last;
      
      List<double> scores = [];

      if (outputTensor.type == TensorType.uint8) {
        final output = Uint8List(classes).reshape(outputShape);
        interpreter.run(input, output);
        final params = outputTensor.params;
        scores = output.map((v) => (v - params.zeroPoint) * params.scale).cast<double>().toList();
      } else {
        // مخرجات Float32 - التنسيق الأكثر شيوعاً
        final output = List.generate(outputShape[0], (_) => List<double>.filled(classes, 0.0));
        interpreter.run(input, output);
        scores = output[0];
      }

      // 2. معالجة النتائج (Softmax + Top K)
      debugPrint("RAW MODEL OUTPUT: $scores");
      final tempResults = _topKFromScores(scores, k: 4);

      if (tempResults.isEmpty) {
        _setErrorSafely(runId, "No landmark detected.");
        return;
      }

      if (!mounted || runId != _inferenceRunId) return;
      setState(() {
        _predictions = tempResults;
        _topLandmark = tempResults.first.name;
        _isLoading = false;
      });
    } catch (e) {
      _setErrorSafely(runId, "Analysis error: $e");
    } finally {
      if (runId == _inferenceRunId) {
        _isRunningInference = false;
      }
    }
  }

  @override
  void dispose() {
    _interpreter?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Column(
        children: [
          // الـ Header (AppBar يدوي)
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 12, 10),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.primary),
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
                  const SizedBox(height: 4),
                  // عرض الصورة المختارة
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

                  // عرض الحالة (تحميل - خطأ - نتائج)
                  if (_isLoading)
                    const _LoadingState()
                  else if (_error != null)
                    _ErrorCard(message: _error!, onRetry: _runInference)
                  else
                    _ResultsCard(
                      topLandmark: _topLandmark ?? 'Unknown',
                      predictions: _predictions,
                    ),

                  const SizedBox(height: 26),
                  
                  // زر إعادة المسح
                  _buildScanButton(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScanButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton.icon(
        onPressed: _runInference,
        icon: const Icon(Icons.refresh_rounded),
        label: const Text('Scan Again', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }
}

// --- ويدجيت النتائج ---
class _ResultsCard extends StatelessWidget {
  final String topLandmark;
  final List<_LandmarkScore> predictions;

  const _ResultsCard({required this.topLandmark, required this.predictions});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.92),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.22)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Top Result', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          Text(topLandmark, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black87)),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(),
          ),
          ...predictions.map((item) => _ScoreRow(item: item)),
        ],
      ),
    );
  }
}

// --- ويدجيت شريط النسبة ---
class _ScoreRow extends StatelessWidget {
  final _LandmarkScore item;
  const _ScoreRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(item.name, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
              ),
              // Display raw value if outside 0..1 range
              Text(
                item.confidence > 1.0 || item.confidence < 0.0 
                  ? "Raw: ${item.confidence.toStringAsFixed(2)}" 
                  : "${(item.confidence * 100).toStringAsFixed(1)}%", 
                style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: item.confidence.clamp(0.0, 1.0),
              minHeight: 7,
              backgroundColor: Colors.grey.shade200,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

// --- ويدجيت التحميل ---
class _LoadingState extends StatelessWidget {
  const _LoadingState();
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 40),
        child: Column(
          children: [
            CircularProgressIndicator(color: AppColors.primary),
            SizedBox(height: 16),
            Text('Analyzing Landmark...', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

// --- ويدجيت الخطأ ---
class _ErrorCard extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorCard({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          Text(message, style: TextStyle(color: Colors.red.shade800)),
          TextButton.icon(onPressed: onRetry, icon: const Icon(Icons.refresh), label: const Text("Retry")),
        ],
      ),
    );
  }
}

class _LandmarkScore {
  final String name;
  final double confidence;
  _LandmarkScore({required this.name, required this.confidence});
}