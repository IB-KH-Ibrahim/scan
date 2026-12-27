import 'dart:io';
import 'dart:ui';
import 'dart:typed_data';

import 'package:document_scan/document_scan.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ScanService {
  final ImagePicker _imagePicker = ImagePicker();
  final DocumentScanner _documentScanner = DocumentScanner();

  Future<bool> validateImageQuality(
    File image, {
    double minBrightness = 40,
    double maxBrightness = 245,
    double minSharpness = 80,
  }) async {
    if (!await image.exists()) return false;

    final bytes = await image.readAsBytes();

    if (bytes.isEmpty) return false;

    Codec? codec;
    Image? decodedImage;

    try {
      codec = await instantiateImageCodec(bytes, targetWidth: 256);

      final frame = await codec.getNextFrame();
      decodedImage = frame.image;

      final data = await decodedImage.toByteData(
        format: ImageByteFormat.rawRgba,
      );

      if (data == null) return false;

      final width = decodedImage.width;
      final height = decodedImage.height;

      if (width < 3 || height < 3) return false;

      final pixels = data.buffer.asUint8List(
        data.offsetInBytes,
        data.lengthInBytes,
      );

      final luminance = Uint8List(width * height);

      double brightnessSum = 0;

      // Calculate grayscale brightness.
      for (int i = 0; i < width * height; i++) {
        final offset = i * 4;

        final r = pixels[offset];
        final g = pixels[offset + 1];
        final b = pixels[offset + 2];

        final gray = (0.299 * r + 0.587 * g + 0.114 * b).round();

        luminance[i] = gray;
        brightnessSum += gray;
      }

      final brightness = brightnessSum / (width * height);

      // Check brightness.
      if (brightness < minBrightness || brightness > maxBrightness) {
        return false;
      }

      // Calculate Laplacian variance.
      double sum = 0;
      double sumSquared = 0;
      int count = 0;

      for (int y = 1; y < height - 1; y++) {
        for (int x = 1; x < width - 1; x++) {
          final index = y * width + x;

          final laplacian =
              luminance[index - 1] +
              luminance[index + 1] +
              luminance[index - width] +
              luminance[index + width] -
              4 * luminance[index];

          sum += laplacian;
          sumSquared += laplacian * laplacian;
          count++;
        }
      }

      if (count == 0) return false;

      final mean = sum / count;

      final sharpness = (sumSquared / count) - (mean * mean);

      // Reject blurry images.
      if (sharpness < minSharpness) return false;

      return true;
    } finally {
      decodedImage?.dispose();
      codec?.dispose();
    }
  }

  bool validateCorners(
    DocumentCorners corners, {
    double minArea = 0.03,
    double maxArea = 0.95,
    double? minConfidence,
  }) {
    if (minArea < 0 || maxArea > 1 || minArea > maxArea) {
      throw ArgumentError('Invalid area boundaries.');
    }

    final points = corners.toList();

    // Check corner coordinates.
    final insideImage = points.every(
      (point) =>
          point.x.isFinite &&
          point.y.isFinite &&
          point.x >= 0 &&
          point.x <= 1 &&
          point.y >= 0 &&
          point.y <= 1,
    );

    if (!insideImage) return false;

    // Check document shape.
    if (!corners.isConvex) return false;

    // Check document area.
    if (corners.area < minArea || corners.area > maxArea) {
      return false;
    }

    // Check detection confidence.
    if (minConfidence != null) {
      final confidence = corners.confidence;

      if (confidence == null || confidence < minConfidence) {
        return false;
      }
    }

    return true;
  }

  Future<File> scanDocument() async {
    try {
      final image = await _imagePicker.pickImage(source: ImageSource.camera);
      final directory = await Directory.systemTemp.createTemp('document_scan_');
      if (image == null) throw Exception("exit");
      final input = ScanInput.file(image.path);

      final qualityAccepted = await validateImageQuality(File(image.path));

      if (!qualityAccepted) return throw Exception("file no accepted");

      final corners = await _documentScanner.detectCorners(
        input,
        sensitivity: DetectionSensitivity.strict,
      );
      if (corners == null && !validateCorners(corners!)) {
        return throw Exception("file no accepted");
      }
      final result = await _documentScanner.scan(
        input,
        corners: corners,
        output: ScanOutputFormat.png,
        background: true,
      );
      final scannedFile = File(
        '${directory.path}/document_'
        '${DateTime.now().microsecondsSinceEpoch}.png',
      );
      if (result == null) throw Exception("file no accepted");
      await scannedFile.writeAsBytes(result.bytes, flush: true);

      return scannedFile;
    } catch (e) {
      throw Exception(e);
    }
  }
}
