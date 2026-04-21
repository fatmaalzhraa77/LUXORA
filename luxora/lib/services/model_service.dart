import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

class ModelService {
  Interpreter? _interpreter;

  static const int inputSize = 224;
  static const int numChannels = 3;
  static const int numClasses = 4;

  Future<void> loadModel() async {
    if (_interpreter != null) return;

    _interpreter = await Interpreter.fromAsset(
      'assets/model/luxora_model (1).tflite',
      options: InterpreterOptions()..threads = 4,
    );

    debugPrint("✅ Model loaded");
  }

  // ✅ Center Crop (زي أغلب موديلات Python)
  img.Image _centerCrop(img.Image src) {
    final size = src.width < src.height ? src.width : src.height;

    final offsetX = ((src.width - size) / 2).round();
    final offsetY = ((src.height - size) / 2).round();

    return img.copyCrop(
      src,
      x: offsetX,
      y: offsetY,
      width: size,
      height: size,
    );
  }

  // ✅ نفس preprocessing بتاع Python
  img.Image _preprocess(img.Image image) {
    final cropped = _centerCrop(image);

    return img.copyResize(
      cropped,
      width: inputSize,
      height: inputSize,
      interpolation: img.Interpolation.linear,
    );
  }

  // ✅ normalization = /255 فقط (زي Python)
  Float32List _imageToInput(img.Image image) {
    final input = Float32List(inputSize * inputSize * numChannels);

    int index = 0;

    for (int y = 0; y < inputSize; y++) {
      for (int x = 0; x < inputSize; x++) {
        final pixel = image.getPixel(x, y);

        input[index++] = pixel.r / 255.0;
        input[index++] = pixel.g / 255.0;
        input[index++] = pixel.b / 255.0;
      }
    }

    return input;
  }

  List<double> _runSingle(img.Image image) {
    final input = _imageToInput(image);

    final inputReshaped = input.reshape([
      1,
      inputSize,
      inputSize,
      numChannels,
    ]);

    final output = List.generate(
      1,
      (_) => List.filled(numClasses, 0.0),
    );

    _interpreter!.run(inputReshaped, output);

    return List<double>.from(output[0]);
  }

  Future<List<double>> runModel(File imageFile) async {
    if (_interpreter == null) {
      throw Exception("Model not loaded");
    }

    final bytes = await imageFile.readAsBytes();

    // ✅ يقلل lag جدًا
    final original = await compute(img.decodeImage, bytes);

    if (original == null) {
      throw Exception("Invalid image");
    }

    final base = _preprocess(original);

    List<List<double>> preds = [];

    // ✅ TTA مطابق + متوازن
    preds.add(_runSingle(base));

    // flip
    preds.add(_runSingle(img.flipHorizontal(base)));

    // brightness خفيف (مش قوي زي قبل)
    preds.add(_runSingle(img.adjustColor(base, brightness: 0.05)));

    // contrast خفيف
    preds.add(_runSingle(img.adjustColor(base, contrast: 1.1)));

    // zoom بسيط
    final zoomCrop = img.copyCrop(
      base,
      x: (inputSize * 0.1).toInt(),
      y: (inputSize * 0.1).toInt(),
      width: (inputSize * 0.8).toInt(),
      height: (inputSize * 0.8).toInt(),
    );

    final zoomResized = img.copyResize(
      zoomCrop,
      width: inputSize,
      height: inputSize,
    );

    preds.add(_runSingle(zoomResized));

    // 🔥 average (زي Python بالظبط)
    List<double> finalResult = List.filled(numClasses, 0.0);

    for (var p in preds) {
      for (int i = 0; i < numClasses; i++) {
        finalResult[i] += p[i];
      }
    }

    for (int i = 0; i < numClasses; i++) {
      finalResult[i] /= preds.length;
    }

    debugPrint("FINAL OUTPUT (TTA AVG): $finalResult");

    return finalResult;
  }

  void dispose() {
    _interpreter?.close();
    _interpreter = null;
  }
}