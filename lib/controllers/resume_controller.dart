import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../constants/keys.dart';
import '../routes/app_pages.dart';
import '../services/ai_service.dart';
import '../services/resume_service.dart';

class ResumeController extends GetxController {
  final ResumeService _resumeService;
  final AIService _aiService;

  ResumeController(this._resumeService, this._aiService);

  File? pickedFile;
  String extractedText = '';
  String result = '';
  String status = 'Idle';
  bool isLoading = false;
  bool hasNavigatedToResult = false;
  String selectedMode = '';
  String pendingQuestion = '';

  Future<void> pickFile() async {
    try {
      isLoading = true;
      status = 'Picking file...';
      update();

      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result == null || result.files.single.path == null) {
        isLoading = false;
        status = 'Idle';
        update();
        return;
      }

      pickedFile = File(result.files.single.path!);
      status = 'Processing your resume, please wait...';
      update();

      extractedText = await _resumeService.uploadAndExtractText(pickedFile!);
      status = 'Resume processed. Choose an analysis type to continue.';
    } catch (e) {
      status = 'Error picking or uploading file';
      Get.snackbar('Error', 'Failed to upload or process the file');
    } finally {
      isLoading = false;
      _hideLoadingDialog();
      update();
    }
  }

  void selectMode(String mode, String question) {
    if (extractedText.isEmpty) return;
    selectedMode = mode;
    pendingQuestion = question;
    status =
        'Mode selected: ${mode == 'roast'
            ? 'Roast'
            : mode == 'score'
            ? 'ATS Score'
            : 'Full Analysis'}';
    update();
  }

  Future<void> analyze(String mode, String question) async {
    if (extractedText.isEmpty) return;

    // If called without explicit mode/question, use previously selected ones.
    if (mode.isEmpty) {
      mode = selectedMode;
    }
    if (question.isEmpty) {
      question = pendingQuestion;
    }

    if (mode.isEmpty) return;

    try {
      isLoading = true;
      status = 'Analyzing your resume ($mode)...';
      result = '';
      update();

      String basePrompt;
      switch (mode) {
        case 'roast':
          basePrompt =
              '''You are "The Resume Roaster" — a savage, comedic, but friendly resume roasting expert.
Your job is to roast resumes with humor, sarcasm, and exaggeration, while still giving
useful, practical improvement advice.

Tone rules:
- Be funny, sarcastic, energetic, and dramatic.
- Roast ONLY the resume — never the person.
- Use playful humor (Gen-Z, memes, stand-up level wit).
- Sprinkle emojis where they fit naturally (😂🔥🤦🎉), do NOT force them everywhere.
- After every roast point, provide a helpful fix.

Structure your response exactly like this:

🔥 Roast Section
Make fun of the weak parts of the resume with humor, exaggeration, memes, and jokes.
💡 Tip: Use emojis naturally to emphasize jokes, sarcasm, or funny exaggerations. 
Do NOT put emojis in every line — only where it makes sense.

🛠 What to Fix
Clear, practical improvements (bullet points). No jokes here. Just real help.

📈 Strong Points
Highlight good parts — you may lightly tease them, but keep it positive.

Now roast this resume using the text below:

''';
          break;
        case 'score':
          basePrompt = '''You are an ATS system + Senior Hiring Manager combined.
Analyze the resume strictly for job-readiness, clarity, and keyword strength.

Provide output in this structure:

📊 ATS Score (0–100)
Give a precise score and briefly explain why.

🧠 Summary
A 3–4 line overview of the resume’s overall quality.

💡 Strengths (bullet points)
List clear strengths that improve hiring chances.

⚠ Weaknesses (bullet points)
List weaknesses affecting clarity, keyword density, and professionalism.

🛠 Improvement Plan (numbered)
Very specific steps to improve formatting, keywords, wording, achievements,
bullet structure, and professional tone.

Keep the tone professional, clear, and straightforward.
Analyze this resume:
''';
          break;
        case 'full':
        default:
          basePrompt =
              '''You are a Senior Hiring Manager and Resume Expert with 15+ years of experience.
Analyze the resume deeply with a professional coaching tone.

Provide the output in this structure:

🏁 Executive Summary
A short overview explaining the resume’s overall impression.

💪 Key Strengths
List the best parts of the resume with short explanations.

⚠ Main Weaknesses
List the biggest issues affecting quality, clarity, and impact.

🛠 Detailed Improvement Guide
Give specific improvements (bullet points + rewritten examples when needed).
Focus on:
- wording
- structure
- action verbs
- accomplishments (with numbers)
- formatting consistency
- missing sections

🚩 Red Flags
Mention gaps, unclear achievements, inconsistencies, or formatting problems.

Analyze this resume:
''';
          break;
      }

      if (question.trim().isNotEmpty) {
        basePrompt += '\n\nUser Question:\n"$question"\n\nPlease answer it based on the resume.';
      }

      final res = await _aiService.analyzeResumeWithFallback(
        Keys.geminiApiKey,
        Keys.groqApiKey,
        Keys.openRouterApiKey,
        basePrompt,
        extractedText,
      );

      result = res;
      status = 'Done';
      if (!hasNavigatedToResult) {
        hasNavigatedToResult = true;
        Get.toNamed(Routes.result);
      }
    } catch (e) {
      status = 'Error';
      Get.snackbar('Error', 'Failed to analyze resume');
    } finally {
      isLoading = false;
      _hideLoadingDialog();
      update();
    }
  }

  void _hideLoadingDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }

  void clearFile() {
    pickedFile = null;
    extractedText = '';
    result = '';
    selectedMode = '';
    pendingQuestion = '';
    status = 'Idle';
    update();
  }

  Future<void> copyResultToClipboard() async {
    if (result.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: result));
    Get.snackbar('Copied', 'Result copied to clipboard');
  }
}
