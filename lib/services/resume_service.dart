import 'dart:io';

import 'package:syncfusion_flutter_pdf/pdf.dart';

import 'api_client.dart';

class ApiException implements Exception {
  final String message;
  ApiException(this.message);

  @override
  String toString() => message;
}

class ResumeService {
  final ApiClient _apiClient;

  ResumeService(this._apiClient);

  Future<String> uploadAndExtractText(File file) async {
    try {
      final bytes = await file.readAsBytes();
      final document = PdfDocument(inputBytes: bytes);
      final text = PdfTextExtractor(document).extractText();
      document.dispose();

      if (text.trim().isEmpty) {
        throw ApiException('No text found in PDF');
      }

      return text;
    } catch (e) {
      throw ApiException('Failed to extract text from PDF');
    }
  }
}
