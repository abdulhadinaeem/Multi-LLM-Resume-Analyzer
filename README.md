# Resume Roaster (SarcasmOS)

Resume Roaster (SarcasmOS) is a Flutter app that extracts text from a PDF resume locally and sends it to AI providers for analysis.

You can choose how you want it judged (Savage Roast, ATS Score, or Full Professional Analysis) and get a formatted, markdown-style report with optional follow-up questions.

---

## Features

- **PDF Upload (Local Text Extraction)**
  - Upload a `.pdf` resume from device storage.
  - Text is extracted locally on-device using `syncfusion_flutter_pdf` (no backend required).

- **Analysis Modes**
  - **Roast** (`roast`) – savage, funny roast + actionable fixes.
  - **ATS Score** (`score`) – simulated ATS + hiring manager score with a breakdown.
  - **Full Analysis** (`full`) – professional, structured feedback and improvement plan.
  - Optional extra question to guide the AI.

- **Multi‑Provider AI with Fallback**
  - Providers are tried in this order:
    - Gemini -> Groq -> OpenRouter

- **Result Rendering**
  - The response is rendered as markdown via `flutter_markdown`.

---

## 📱 Screenshots

No screenshots are committed yet. If you want to add them, place images under `assets/screenshots/` and reference them here.

---

## Tech Stack

- **Framework:** Flutter (Dart SDK ^3.9.2)
- **State Management:** GetX (Reactive State & Dependency Injection)
- **Networking:** `http` (AI calls), `dio` (shared ApiClient / interceptors)
- **Architecture:** GetX Controllers + Views (feature-oriented)
- **Local Storage:** `shared_preferences`

---

## Requirements

- Flutter SDK (Dart SDK constraint in `pubspec.yaml`: `^3.9.2`)
- An API key for at least one provider (Gemini recommended)

---

## Security Notes

- API keys are read from `lib/constants/keys.dart`.
- Do **not** commit real keys to source control.
- If you have already committed keys, rotate/revoke them in the provider dashboards.

---

## Quickstart (Run Locally)

1. Install Flutter and verify your setup:

   ```bash
   flutter doctor
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Configure API keys:

   - Update `lib/constants/keys.dart` with your provider keys.
   - Keys used by the app:
     - `Keys.geminiApiKey`
     - `Keys.groqApiKey`
     - `Keys.openRouterApiKey`

4. Run the app:

   ```bash
   flutter run
   ```

---

## How It Works (High Level)

- **PDF -> Text**
  - `ResumeController.pickFile()` uses `ResumeService.uploadAndExtractText()` to extract text from the PDF locally.
- **Prompt -> AI**
  - `ResumeController.analyze()` builds a prompt based on the selected mode (`roast`, `score`, `full`) and the optional question.
  - `AIService.analyzeResumeWithFallback()` calls providers in order:
    - Gemini -> Groq -> OpenRouter
- **UI**
  - `ResultView` renders the AI response using `flutter_markdown`.

## Project Structure (Key Folders)

```text
assets/
  logo/                      # App icons / branding assets

  screenshots/               # Optional: add screenshots here if you want them in the README

lib/
  bindings/
    initial_binding.dart      # GetX dependency setup (ApiClient, ResumeService, AIService, controllers)
  constants/
    keys.dart                 # API keys for Gemini/Groq/OpenRouter

  controllers/
    resume_controller.dart    # File picking, prompt building, AI calls, navigation
    theme_controller.dart     # Theme mode persistence and switching

  routes/
    app_pages.dart            # GetX routes (home, result)

  services/
    api_client.dart           # Dio client (currently not used by AI calls)
    resume_service.dart       # PDF -> text extraction
    ai_service.dart           # AI calls: Gemini, Groq, OpenRouter + fallback logic

  themes/
    app_theme.dart            # App light/dark theme definitions

  views/
    home_view.dart            # Main screen (upload, mode selection)
    result_view.dart          # Markdown report + follow-up questions

  widgets/
    upload_card.dart
    action_buttons.dart
    question_field.dart
    result_card.dart
    theme_switcher.dart

  main.dart                   # App entrypoint

pubspec.yaml                  # Dependencies and asset configuration
```
