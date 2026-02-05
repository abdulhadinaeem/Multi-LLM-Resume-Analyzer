import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AIService {
  static const String _geminiModel = 'gemini-2.5-flash';
  static const String _groqModel = 'llama-3.3-70b-versatile';
  static const String _openRouterModel = 'tngtech/tng-r1t-chimera:free';

  /// Calls the Google Gemini API to analyze the resume.
  ///
  /// [apiKey] - The API key for Google Gemini.
  /// [prompt] - The prompt for the AI (e.g., "Analyze this resume and suggest improvements").
  /// [resumeText] - The extracted text from the resume PDF.
  ///
  /// Returns the AI response as a string.
  /// Throws an exception on failure.
  Future<String> analyzeWithGemini(String apiKey, String prompt, String resumeText) async {
    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/$_geminiModel:generateContent?key=$apiKey',
    );
    final body = jsonEncode({
      'contents': [
        {
          'parts': [
            {'text': '$prompt\n\n$resumeText'},
          ],
        },
      ],
    });

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: body,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['candidates'][0]['content']['parts'][0]['text'];
    } else {
      throw Exception('Gemini API error: ${response.statusCode} - ${response.body}');
    }
  }

  /// Calls the Groq API to analyze the resume.
  ///
  /// [apiKey] - The API key for Groq.
  /// [prompt] - The prompt for the AI (e.g., "Analyze this resume and suggest improvements").
  /// [resumeText] - The extracted text from the resume PDF.
  ///
  /// Returns the AI response as a string.
  /// Throws an exception on failure.
  Future<String> analyzeWithGroq(String apiKey, String prompt, String resumeText) async {
    final url = Uri.parse('https://api.groq.com/openai/v1/chat/completions');
    final body = jsonEncode({
      'model': _groqModel,
      'messages': [
        {'role': 'user', 'content': '$prompt\n\n$resumeText'},
      ],
    });

    final response = await http.post(
      url,
      headers: {'Authorization': 'Bearer $apiKey', 'Content-Type': 'application/json'},
      body: body,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['choices'][0]['message']['content'];
    } else {
      throw Exception('Groq API error: ${response.statusCode} - ${response.body}');
    }
  }

  /// Calls the OpenRouter API to analyze the resume.
  ///
  /// [apiKey] - The API key for OpenRouter.
  /// [prompt] - The prompt for the AI (e.g., "Analyze this resume and suggest improvements").
  /// [resumeText] - The extracted text from the resume PDF.
  ///
  /// Returns the AI response as a string.
  /// Throws an exception on failure.
  Future<String> analyzeWithOpenRouter(String apiKey, String prompt, String resumeText) async {
    final url = Uri.parse('https://openrouter.ai/api/v1/chat/completions');
    final body = jsonEncode({
      'model': _openRouterModel,
      'messages': [
        {'role': 'user', 'content': '$prompt\n\n$resumeText'},
      ],
    });

    final response = await http.post(
      url,
      headers: {'Authorization': 'Bearer $apiKey', 'Content-Type': 'application/json'},
      body: body,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['choices'][0]['message']['content'];
    } else {
      throw Exception('OpenRouter API error: ${response.statusCode} - ${response.body}');
    }
  }

  /// High-level function to analyze the resume with fallback.
  ///
  /// Tries Gemini first, falls back to Groq if it fails, then to OpenRouter.
  ///
  /// [geminiApiKey] - API key for Gemini.
  /// [groqApiKey] - API key for Groq.
  /// [openRouterApiKey] - API key for OpenRouter.
  /// [prompt] - The prompt for the AI.
  /// [resumeText] - The extracted resume text.
  ///
  /// Returns the AI response as a string.
  /// Throws an exception if all APIs fail.
  Future<String> analyzeResumeWithFallback(
    String geminiApiKey,
    String groqApiKey,
    String openRouterApiKey,
    String prompt,
    String resumeText,
  ) async {
    try {
      return await analyzeWithGemini(geminiApiKey, prompt, resumeText);
    } catch (e) {
      debugPrint('Gemini failed: $e. Falling back to Groq...');
      try {
        return await analyzeWithGroq(groqApiKey, prompt, resumeText);
      } catch (e) {
        debugPrint('Groq failed: $e.');
        if (openRouterApiKey.isEmpty) {
          throw Exception(
            'All AI APIs failed and no OpenRouter API key is configured. Last error: $e',
          );
        }
        debugPrint('Falling back to OpenRouter...');
        try {
          return await analyzeWithOpenRouter(openRouterApiKey, prompt, resumeText);
        } catch (e) {
          debugPrint('OpenRouter failed: $e');
          throw Exception('All AI APIs failed: $e');
        }
      }
    }
  }
}
