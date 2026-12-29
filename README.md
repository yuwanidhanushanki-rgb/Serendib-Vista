# Serendib Vista — Sri Lanka Travel & Tourism (CI6330)

Unified **Flutter & Dart** travel and tourism mobile application inspired by three open-source travel projects and tailored completely for **Sri Lanka** with **offline-first sync**, **18 bundled local Sri Lanka photographs**, and full **trilingual localization** (**English**, **සිංහල**, **தமிழ்**).

> **Academic Integrity Notice:** Inspired by architectural patterns and concepts from `sohailmahmud/TripPilot`, `tenSunFree/travel-audio-guide-flutter`, and `QaswarSarfrazcodes/tripline-travel-app`. Review and customize for your individual Kingston University CI6330 submission and maintain progressive Git commit history.

## Key Features
- **14 Functional Screens** (excluding Splash & Onboarding):
  1. Explore Dashboard (Hero Banner, Live Open-Meteo Weather, Search, Category Filters, Hidden Gems, Smart Tools)
  2. Interactive Sri Lanka Map (`flutter_map` OpenStreetMap pins + preview cards)
  3. Destination Detail (Live Weather + AQI, Offline Audio Guide Player, Practical Info, Favorites, Reviews CRUD, Share, Maps Directions)
  4. My Trips Planner (Full Trip CRUD, Budget Progress, QR Code Export)
  5. Trip Detail (4 tabs: Itinerary CRUD, Expenses CRUD + Custom Donut Chart, Digital Travel Journal CRUD, Smart Packing Checklist)
  6. AI Trip Blueprint Generator & Travel Assistant Chat
  7. Budget & Search (Flights/Trains/Hotels/Activities Search, Deal Detection, Budget Optimizer, Currency Converter USD/EUR/GBP/INR/AUD ↔ LKR)
  8. Offline Audio Guides Catalog (Download-for-offline toggle, built-in media player, trilingual TTS narration)
  9. Community Hub (Trip Buddies Matchmaker, Ask Locals Q&A CRUD, Hidden Gems Submission & Moderation queue)
  10. Profile & Settings (Auth with `LoginGuard` brute-force lockout & strong password validation, Travel Stats Bar Chart, Reminders CRUD, Sri Lanka ETA/Visa Checker, Offline Sync Simulator, Sync Logs, Light/Dark Theme, Instant EN/සිං/தமி Language Switcher)
- **Custom UI Components:**
  - `SerendibLogo` (CustomPainter Sri Lanka lotus & sunrise crest)
  - `SerendibDestinationCard`
  - `AudioGuidePlaybackCard`
  - `BudgetDonutChart` & `StatsBarChart`
  - `LanguageSwitchChip` & `OfflineSyncBanner`
- **18 Bundled High-Resolution Sri Lanka Photos** under `assets/images/` (works 100% offline; credits in `assets/images/ATTRIBUTION.md`).

## Requirements & SDK Setup
- **Flutter SDK:** `3.50.1` (stable) — located locally on this PC at `C:\Users\LENOVO\.puro\envs\stable\flutter`
- **Dart SDK:** `3.14.0`
- **Android Studio / VS Code** with Flutter & Dart extensions (plus Android SDK for APK builds)

## Quick Run Commands
```powershell
cd C:\Users\LENOVO\OneDrive\Desktop\APP\serendib_vista
flutter pub get
flutter analyze
flutter test
flutter run
```
To build a **release APK** for submission:
```powershell
flutter build apk --release
```
*(If Windows asks for Developer Mode symlinks when running desktop plugins, run `start ms-settings:developers` and toggle Developer Mode ON, or run directly on Android emulator / device / Web.)*
