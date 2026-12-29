# Chapter 1 – Cover Page

|  |  |
|---|---|
| **Institution** | Kingston University / ESOFT |
| **Module Code** | CI6330 |
| **Module Title** | Mobile Application Development |
| **Assessment Title** | Coursework 2 – Flutter Mobile Application with Backend Integration |
| **Project Name** | Serendib Vista — Sri Lanka Travel & Tourism |
| **Student Name** | [INSERT STUDENT NAME] |
| **Student ID** | [INSERT STUDENT ID] |
| **Lecturer** | Ms. Deshani Ranasingha |
| **Academic Year** | 2026/2027 |

<div style="text-align:center; margin-top: 180px;">

# Serendib Vista

## A Flutter-Based Sri Lanka Travel and Tourism Mobile Application

**Coursework 2 Technical Report**

</div>

<div style="page-break-after: always;"></div>

# Chapter 2 – Table of Contents

1. [Chapter 1 – Cover Page](#chapter-1--cover-page)
2. [Chapter 2 – Table of Contents](#chapter-2--table-of-contents)
3. [Chapter 3 – Project Overview](#chapter-3--project-overview)
4. [Chapter 4 – Application Features and Functionalities](#chapter-4--application-features-and-functionalities)
5. [Chapter 5 – Application Architecture](#chapter-5--application-architecture)
6. [Chapter 6 – Online and Offline Implementation](#chapter-6--online-and-offline-implementation)
7. [Chapter 7 – API Implementation](#chapter-7--api-implementation)
8. [Chapter 8 – Backend Integration](#chapter-8--backend-integration)
9. [Chapter 9 – Third-Party Libraries and Packages](#chapter-9--third-party-libraries-and-packages)
10. [Chapter 10 – UI/UX Design](#chapter-10--uiux-design)
11. [Chapter 11 – Testing and Test Cases](#chapter-11--testing-and-test-cases)
12. [Chapter 12 – Issues and Fixes](#chapter-12--issues-and-fixes)
13. [Chapter 13 – Version Control and GitHub](#chapter-13--version-control-and-github)
14. [Chapter 14 – Conclusion and References](#chapter-14--conclusion-and-references)

## List of Figures

| Figure | Title |
|---|---|
| Figure 2.1 | Splash-to-main application navigation flow |
| Figure 4.1 | Main bottom-navigation structure |
| Figure 5.1 | Overall application architecture |
| Figure 5.2 | Provider and data-flow diagram |
| Figure 6.1 | Online/offline architecture |
| Figure 6.2 | Synchronisation flow |
| Figure 7.1 | External API request processing |
| Figure 8.1 | Current backend integration architecture |
| Figure 8.2 | Local persistence structure |
| Figure 10.1 | Application wireframe summary |

## List of Tables

| Table | Title |
|---|---|
| Table 3.1 | Identified project problems and responses |
| Table 3.2 | Project scope |
| Table 4.1 | Screen-by-screen functionality |
| Table 4.2 | Local CRUD operations |
| Table 5.1 | Project folders and responsibilities |
| Table 6.1 | Persistence keys and data |
| Table 7.1 | Implemented external API endpoints |
| Table 8.1 | Backend implementation status |
| Table 9.1 | Direct dependencies |
| Table 10.1 | Application colour palette |
| Table 11.1 | Automated test-case results |
| Table 11.2 | Manual test cases |
| Table 12.1 | Genuine issues and fixes |
| Table 13.1 | Repository status |

<div style="page-break-after: always;"></div>

# Chapter 3 – Project Overview

## 3.1 Introduction

Serendib Vista is a Flutter and Dart mobile application for discovering, planning and documenting travel in Sri Lanka. The project combines destination discovery, an interactive map, trip planning, local audio guides, a community area, budget tools and profile settings in one application.

The implementation is contained in the `serendib_vista` root. Its source consists of 44 Dart files, including 14 primary/secondary application screens, 17 destination records, 12 seeded travel listings, three Provider-based state objects, three external data services and one SharedPreferences-backed local database abstraction.

## 3.2 Background of the Project

The application was developed for CI6330 Coursework 2. The README describes the project as a unified implementation inspired by TripPilot, Travel Audio Guide and Tripline concepts, but adapted to Sri Lankan destinations and travel needs. It provides trilingual text in English, Sinhala and Tamil, 18 bundled images, and local/offline cached content.

The project uses Material 3 widgets and is organised into `core`, `data`, `models`, `providers`, `screens` and `services`. The student-facing concept is a complete travel companion rather than a collection of unrelated demonstration screens.

## 3.3 Problem Statement

Travellers can encounter fragmented information across different websites and applications. Budget comparisons, destination information, practical details, itineraries, expenses and offline resources may be separated. Serendib Vista addresses this problem by presenting locally seeded Sri Lanka data and live external information in a coherent interface.

The following limitations are important: the application has no custom server repository, no remote database, no authenticated backend and no real cloud synchronisation. Its “sync” mechanism currently rechecks a live weather endpoint and marks queued operations as flushed locally; it does not send the operation payload to a server.

| Table 3.1 – Identified project problems and responses | |
|---|---|
| Problem | Implemented response |
| Destination information is difficult to compare | Home search, category filters and destination detail screens |
| Travellers need offline information | Bundled destinations, images and SharedPreferences persistence |
| Trip details are spread across tools | Trip itinerary, expenses, journal and packing in a trip detail view |
| Currency and prices vary | USD to LKR fallback rates and a live Frankfurter API attempt |
| Language accessibility | English, Sinhala and Tamil interface strings and destination names |
| Internet-dependent features fail | Cached weather/AQI/currency fallbacks and offline simulation |

## 3.4 Aim of the Project

The project aims to provide a practical Sri Lanka-focused Flutter travel application that combines discovery, planning and personal travel records, while continuing to operate with locally stored data when external services are unavailable.

## 3.5 Project Objectives

1. Implement navigation across onboarding, authentication and a five-section main application.
2. Present Sri Lankan destinations with trilingual names and descriptions.
3. Provide destination search, category filtering and an OpenStreetMap-based map.
4. Implement local trip, itinerary, expense, journal and packing data.
5. Support favourites, reviews, reminders, community posts, questions and hidden-gem submissions.
6. Integrate live weather, air quality and currency APIs with fallback behaviour.
7. Provide text-to-speech destination guides in available languages.
8. Persist preferences and application data using SharedPreferences.
9. Provide light/dark themes and trilingual localisation.
10. Record actual testing and identify implementation limitations honestly.

## 3.6 Target Users

- Tourists planning a Sri Lanka visit.
- Domestic travellers comparing destinations and budgets.
- Users seeking a trilingual interface.
- Travellers who need downloaded/seeded offline destination information.
- Students demonstrating Flutter state management, local persistence and REST integration.

## 3.7 Proposed Solution

The proposed solution is a provider-driven Flutter application. `AppStateProvider` owns mutable application data and delegates JSON persistence to `LocalDatabase`. Locale and theme settings have dedicated providers. Screen-specific state is managed with `StatefulWidget` and `setState`.

`SriLankaSeedData` supplies destinations and travel listings. External HTTP calls use `package:http` for Open-Meteo weather, Open-Meteo air quality and Frankfurter currency conversion. `flutter_map` loads OpenStreetMap tiles; `flutter_tts` provides narration.

## 3.8 Scope of the Application

| Table 3.2 – Project scope |
|---|
| In scope: destination browsing, map markers, destination details, favourites, reviews, trip CRUD, itinerary and expense management, journal entries, packing lists, an AI-style local trip generator, community lists, budget tools, currency conversion, weather/AQI, TTS, local authentication state, theming and localisation. |
| Partially implemented: “offline sync” uses a local queue and a weather connectivity check, but does not transmit queue records to a backend. |
| Not implemented: external account registration, server-side authentication, passwords stored in a database, payment processing, real messaging, real buddy matchmaking, server moderation, a REST backend, and real cloud CRUD APIs. |

## 3.9 Main Application Features

- Three-page onboarding flow with trilingual language selection.
- Login and signup form with local validation and guest access.
- Explore dashboard with live weather, search and category filtering.
- Interactive map with destination preview cards.
- Destination details with weather/AQI, audio, favourites, sharing and reviews.
- Trip creation, editing and deletion.
- Itinerary, expense, journal and packing management.
- Local AI-style blueprint and rule-based travel assistant.
- Flight, train, hotel and activity listing search.
- Budget optimisation and offline currency conversion.
- Community buddies, Q&A, answers and hidden-gem submission/moderation.
- Profile settings, reminders, ETA/Visa guidance and sync status.

<div style="page-break-after: always;"></div>

# Chapter 4 – Application Features and Functionalities

## 4.1 Application Overview

The application starts at `SplashScreen`, initialises `AppStateProvider`, theme and locale settings, and then routes to `OnboardingScreen` or `MainShell`. When a signed-in user is found in SharedPreferences, the splash screen routes directly to the main shell. Otherwise, it routes to onboarding.

[SCREENSHOT PLACEHOLDER – Splash Screen]

**Caption:** Splash screen showing the Serendib Vista logo, trilingual project name and application loading state.

```mermaid
flowchart TD
    A[SplashScreen] --> B[AppStateProvider.initialize]
    B --> C{Saved user?}
    C -->|Yes| D[MainShell]
    C -->|No| E[OnboardingScreen]
    E --> F[AuthScreen]
    F --> D
```

**Figure 2.1 – Splash-to-main application navigation flow**

## 4.2 Main Features

The primary application features are implemented in `lib/screens` and backed by `AppStateProvider`.

| Table 4.1 – Screen-by-screen functionality |
|---|
| `splash_screen.dart`: initialises providers and persisted data; holds on screen for 1.4 seconds; routes based on login state. |
| `onboarding_screen.dart`: three PageView slides; skip and next actions; language selection. |
| `auth_screen.dart`: login/signup toggle, guest sign-in, validators and brute-force lockout. |
| `home_screen.dart`: live Colombo weather, search, categories, destination cards, hidden gems and quick tools. |
| `map_screen.dart`: OpenStreetMap tiles, destination markers, selected preview and detail navigation. |
| `destination_detail_screen.dart`: live weather/AQI, map directions, favourites, sharing, trip selection, reviews and TTS. |
| `trip_planner_screen.dart`: trip create/edit/delete, cards, budget progress and QR export. |
| `trip_detail_screen.dart`: four tabs for itinerary, expenses, journal and packing. |
| `ai_assistant_screen.dart`: local rule-based assistant and AI-style blueprint generator. |
| `budget_search_screen.dart`: listing/deal search, budget optimiser and currency conversion. |
| `audio_guides_screen.dart`: destination guide catalogue, playback and downloaded filtering. |
| `community_screen.dart`: buddies, local questions/answers and hidden gems. |
| `profile_settings_screen.dart`: account, theme, language, offline simulation, reminders, ETA and statistics. |

## 4.3 Screen-by-Screen Functionality

### 4.3.1 Onboarding

`OnboardingScreen` contains three in-code slide records. Each slide stores English, Sinhala and Tamil titles and descriptions. `LocaleProvider` controls the displayed language. The skip button and final “Get Started” action navigate to `AuthScreen`.

[SCREENSHOT PLACEHOLDER – Onboarding Screen]

**Caption:** A trilingual onboarding slide with image, title, subtitle and page controls.

### 4.3.2 Authentication

`AuthScreen` supports login and signup modes. The signup mode requires a name. Email and password are validated by `emailValidator` and `strongPasswordValidator`. The password is not submitted to a backend or persisted; it is used only in form validation and lockout state.

`LoginGuard` keeps failed-attempt and lockout values in SharedPreferences. Five invalid submissions trigger a five-minute lockout.

[SCREENSHOT PLACEHOLDER – Authentication Screen]

**Caption:** Login/signup form, validation fields and guest-login option.

### 4.3.3 Explore Home

`HomeScreen` obtains Colombo weather from `WeatherService`. It filters `SriLankaSeedData.destinations` by category and a text query spanning English, Sinhala, Tamil, city, province and tags. It also lists hidden gems and exposes quick tools for map, AI planning, budget and profile access.

[SCREENSHOT PLACEHOLDER – Application Home Screen]

**Caption:** Hero banner, live/cached weather, search field and destination category filtering.

### 4.3.4 Map

`MapScreen` uses `flutter_map` and `latlong2`. Sri Lanka is initially centred on 7.8731, 80.7718 with zoom 7.3. Marker taps select a destination and move to a zoom of 9.2. Tapping the bottom preview opens `DestinationDetailScreen`.

[SCREENSHOT PLACEHOLDER – Interactive Sri Lanka Map]

**Caption:** OpenStreetMap tile view with category-coded destination markers and a preview card.

### 4.3.5 Destination Details

`DestinationDetailScreen` obtains destination weather and US AQI concurrently. It provides opening hours, entry fee, highlights, practical information, favourites, sharing, external Google Maps directions, trip selection and review CRUD.

[SCREENSHOT PLACEHOLDER – Destination Details Screen]

**Caption:** Destination image, weather/AQI, information, practical details and actions.

### 4.3.6 Trip Planner

`TripPlannerScreen` creates `TripModel` objects with UUID IDs. It provides a card for each trip, date range, destination count, travellers, budget and spent amount. A trip card opens `TripDetailScreen`; a QR action serialises application name, title, duration, budget and stop IDs into JSON.

[SCREENSHOT PLACEHOLDER – Trip Planner Screen]

**Caption:** My Trips list, trip cards, new-trip action and QR export.

### 4.3.7 Trip Detail

`TripDetailScreen` uses four tabs:

- Itinerary: add/edit itinerary entries and mark them complete.
- Expenses: add/edit/delete expenses and show a category donut chart.
- Journal: add/edit/delete journal entries.
- Packing: seeded category-specific checklist items using `VisaChecklistService`.

[SCREENSHOT PLACEHOLDER – Trip Detail Itinerary Tab]

[SCREENSHOT PLACEHOLDER – Trip Detail Expenses Tab]

[SCREENSHOT PLACEHOLDER – Trip Detail Journal Tab]

[SCREENSHOT PLACEHOLDER – Trip Detail Packing Tab]

**Caption:** Four tabs demonstrating the trip-detail CRUD and planning interface.

### 4.3.8 AI Assistant

`AiAssistantScreen` is a local rule-based system, not an external AI API or generative model. `answerQuestion` selects a travel answer by keyword. `generateBlueprintTrip` creates an itinerary and a trip according to style, duration and traveller count.

[SCREENSHOT PLACEHOLDER – AI Assistant Screen]

**Caption:** Blueprint controls, quick prompts and rule-based chat responses.

### 4.3.9 Budget and Search

`BudgetSearchScreen` has three tabs: listings/deals, budget optimiser and currency rates. It uses seed listings and `BudgetOptimizer`. Currency conversion first attempts Frankfurter for relevant live pairs, then uses fixed USD-relative fallback rates.

[SCREENSHOT PLACEHOLDER – Budget and Search Screen]

**Caption:** Travel listing filters, deals and selected-listing budget controls.

### 4.3.10 Audio Guides

`AudioGuidesScreen` shows destination guides and downloaded status. Downloading is represented by an ID set in SharedPreferences and a log entry; it does not download or persist audio files. Playback uses `flutter_tts`.

[SCREENSHOT PLACEHOLDER – Audio Guides Screen]

**Caption:** Audio guide catalogue, filter, playback card and offline indicator.

### 4.3.11 Community

`CommunityScreen` has buddy posts, Ask Locals questions/answers and hidden-gem moderation. All records are local lists persisted through JSON or strings.

[SCREENSHOT PLACEHOLDER – Community Hub]

**Caption:** Community tabs for buddies, local questions and hidden gems.

### 4.3.12 Profile and Settings

`ProfileSettingsScreen` provides profile information, language switching, theme switching, offline simulation, reminders, ETA/Visa guidance and a five-metric bar chart.

[SCREENSHOT PLACEHOLDER – Profile and Settings Screen]

**Caption:** Account, theme, locale and offline settings.

[SCREENSHOT PLACEHOLDER – ETA/Visa Information Screen]

**Caption:** Passport-origin selection and destination requirement guidance.

[SCREENSHOT PLACEHOLDER – Travel Statistics Screen]

**Caption:** Custom bar chart showing trips, favourites, audio, reviews and reminders.

## 4.4 Navigation Structure

The navigation implementation primarily uses `Navigator.push`, `pushReplacement` and `pushAndRemoveUntil`. `MainShell` uses `IndexedStack` and `NavigationBar` to keep five main screens in memory.

```mermaid
flowchart LR
    A[Splash] --> B[Onboarding]
    B --> C[Authentication]
    C --> D[MainShell]
    D --> E[Explore]
    D --> F[Map]
    D --> G[Trips]
    D --> H[Audio]
    D --> I[Community]
    E --> J[Destination Detail]
    E --> K[Profile]
    E --> L[Budget Tools]
    E --> M[AI Assistant]
    G --> N[Trip Detail]
```

**Figure 4.1 – Main bottom-navigation structure**

## 4.5 CRUD Functionalities

The application performs local CRUD through `AppStateProvider` and `LocalDatabase`.

| Table 4.2 – Local CRUD operations |
|---|
| Trips: create, read, update, delete. |
| Itinerary entries: create, read, update and delete through an embedded trip update. |
| Expenses: create, read, update and delete through an embedded trip update. |
| Journal entries: create, read, update and delete through an embedded trip update. |
| Packing items: create/checklist state update through an embedded trip update. |
| Reviews: create and delete. |
| Reminders: create, complete and delete. |
| Q&A: create question and append answers. |
| Buddy posts: create and read. |
| Hidden gems: create, read and moderate local status. |
| Favourites: toggle. |
| Audio downloads: toggle a saved destination-ID set. |

Deletion of a trip or list item removes it from the in-memory list and immediately saves the resulting list to SharedPreferences.

## 4.6 User Interaction and Validation

`emailValidator` requires a reasonable email format. `strongPasswordValidator` requires at least eight characters, an uppercase letter and a digit. `requiredFieldValidator` prevents empty names and required form values. `positiveNumberValidator` validates positive numeric inputs.

Dialogs and bottom sheets provide trip, review, reminder, community and detail-entry interactions. SnackBars report sign-in, sync and save operations.

[SCREENSHOT PLACEHOLDER – Form Validation Message]

[SCREENSHOT PLACEHOLDER – Bottom Sheet Add Destination to Trip]

**Caption:** Examples of validation and modal interaction feedback.

## 4.7 Custom UI Components

- `SerendibLogo`: CustomPainter crest with lotus, sun and wordmark.
- `SerendibDestinationCard`: reusable destination summary card.
- `AudioGuidePlaybackCard`: playback, progress and download controls.
- `BudgetDonutChart`: custom Canvas-based expense distribution chart.
- `StatsBarChart`: custom bar chart for profile statistics.
- `LanguageSwitchChip`: provider-backed language selection.
- `OfflineSyncBanner`: sync status, pending operations and refresh action.

[SCREENSHOT PLACEHOLDER – Custom Logo and Components]

**Caption:** Custom crest, destination card, playback card and custom charts.

<div style="page-break-after: always;"></div>

# Chapter 5 – Application Architecture

## 5.1 Introduction to Application Architecture

Serendib Vista uses a layered, provider-oriented architecture. It is not a formal Clean Architecture implementation, and there are no repository or use-case packages. The important boundaries are presentation, provider state, data access, local seed data, and external service calls.

## 5.2 Architecture Pattern Used

The core pattern is Provider/ChangeNotifier combined with StatefulWidget local state. `AppStateProvider` coordinates application state and persistence. `LocaleProvider` and `ThemeProvider` manage cross-screen preferences. `LocalDatabase` isolates SharedPreferences calls. Services contain API and domain logic.

## 5.3 Overall Architecture Diagram

[DIAGRAM PLACEHOLDER – Overall Application Architecture]

```mermaid
flowchart TD
    U[User] --> UI[Flutter Material Screens]
    UI --> SP[StatefulWidget SetState]
    UI --> PR[Provider ChangeNotifier]
    PR --> AS[AppStateProvider]
    AS --> DB[LocalDatabase]
    DB --> LP[(SharedPreferences)]
    AS --> SD[SriLankaSeedData]
    UI --> SS[Services]
    SS --> WX[Weather API]
    SS --> AQ[Air Quality API]
    SS --> CX[Frankfurter API]
    SS --> OS[OpenStreetMap Tiles]
    SS --> TTS[Flutter TTS]
```

**Figure 5.1 – Overall application architecture**

## 5.4 Presentation Layer

The presentation layer is under `lib/screens` and `lib/core/widgets`. Screens read state through `context.watch` and trigger actions through `context.read`. Screen-specific state such as search text, selected tabs or form values uses `StatefulWidget`.

## 5.5 Business Logic Layer

Business logic is distributed across `AppStateProvider`, `AiPlannerService`, `BudgetOptimizer`, `CurrencyService`, `LoginGuard`, `VisaChecklistService`, `WeatherService`, `LocalPulseService` and `SyncService`. It includes trip updates, queue creation, budget calculations, blueprint generation, validation and API fallback.

## 5.6 Data Access Layer

`LocalDatabase` reads and writes JSON strings or string lists in SharedPreferences. The seed data is memory-resident. Models implement `toJson` and `fromJson` methods, with some fields using Equatable.

## 5.7 Backend Layer

There is no project-owned backend server or remote database. The “backend layer” consists of external public APIs and OpenStreetMap tile delivery. A custom backend is not present. This distinction is reported in Chapter 8.

## 5.8 Project Folder Structure

| Table 5.1 – Project folders and responsibilities |
|---|
| `lib/main.dart`: initialises providers and runs the app. |
| `lib/app.dart`: defines `SerendibVistaApp`, themes, locales and providers. |
| `lib/core/constants`: shared colours. |
| `lib/core/localization`: trilingual application strings. |
| `lib/core/theme`: light and dark ThemeData. |
| `lib/core/utils`: validation and Result type. |
| `lib/core/widgets`: reusable cards, logos, charts and sync controls. |
| `lib/data`: SharedPreferences database abstraction and seed data. |
| `lib/models`: destination, trip and community data structures. |
| `lib/providers`: application, locale and theme state. |
| `lib/screens`: complete application UI. |
| `lib/services`: APIs, sync, TTS, AI, budget and login guard logic. |
| `assets/images`: 18 bundled JPG assets. |
| `test/widget_test.dart`: automated unit/widget tests. |

## 5.9 State Management Approach

`AppStateProvider` extends `ChangeNotifier` and calls `notifyListeners` after mutations. `initialize` loads trips, favourites, reviews, reminders, buddies, questions, hidden gems, audio IDs, sync metadata and user credentials.

Locale and theme providers persist settings separately. App-scope provider construction is in `buildSerendibRoot`:

**Source file:** `lib/app.dart`

```dart
return MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => appState ?? AppStateProvider()),
    ChangeNotifierProvider(create: (_) => localeProvider ?? LocaleProvider()),
    ChangeNotifierProvider(create: (_) => themeProvider ?? ThemeProvider()),
  ],
  child: const SerendibVistaApp(),
);
```

The snippet creates three app-scoped providers. Screens can watch these objects and rebuild only when relevant values notify listeners.

## 5.10 Application Data Flow

[DIAGRAM PLACEHOLDER – Provider and Data Flow]

```mermaid
sequenceDiagram
    participant S as Screen
    participant P as AppStateProvider
    participant D as LocalDatabase
    participant K as SharedPreferences
    S->>P: create/update/delete action
    P->>P: update in-memory list
    P->>D: save operation
    D->>K: JSON or string-list write
    P->>P: queue pending operation
    P->>P: notifyListeners()
    P-->>S: rebuild changed UI
```

**Figure 5.2 – Provider and data-flow diagram**

<div style="page-break-after: always;"></div>

# Chapter 6 – Online and Offline Implementation

## 6.1 Introduction

Serendib Vista implements partial offline functionality. It bundles destination assets and seed data, stores mutable application lists locally and provides offline fallbacks for weather, air quality and currency conversion. However, it does not contain a complete remote database or network synchronisation engine.

## 6.2 Online Functionality

Online functionality occurs in three HTTP services:

- Weather: Open-Meteo current weather.
- Air quality: Open-Meteo US AQI.
- Currency: Frankfurter live conversion.

Map tiles are downloaded by `flutter_map` from OpenStreetMap. Google Maps direction URLs open in an external application.

## 6.3 Backend Communication

HTTP calls use `package:http`. Each service has a timeout of six seconds and closes a newly created client in `finally`. A successful status code is `200`. JSON is decoded locally and converted to domain classes.

## 6.4 Offline Functionality

The application works offline for:

- Destination and listing content seeded in Dart.
- All declared JPG assets.
- Trips, reviews, reminders, buddies, questions and hidden gems stored in SharedPreferences.
- Favourites and downloaded-ID sets.
- Locale and theme preferences.
- Offline currency conversion for any pairs using fixed USD-relative rates.
- Cached weather/AQI values on failed HTTP calls.
- A local AI-style trip generator and rule-based assistant.

The app does not cache audio files. `_downloadedAudioIds` represents a UI/offline label and persisted ID set, not downloaded media.

## 6.5 Local Data Storage

`LocalDatabase` uses SharedPreferences keys prefixed `sv_`.

| Table 6.1 – Persistence keys and data |
|---|
| `sv_trips_v1`: JSON trip records with itinerary, expenses and journal. |
| `sv_favorites_v1`: destination-ID string list. |
| `sv_reviews_v1`: JSON review records. |
| `sv_reminders_v1`: JSON reminder records. |
| `sv_buddies_v1`: JSON buddy records. |
| `sv_questions_v1`: JSON question/answer records. |
| `sv_hidden_gems_v1`: JSON hidden-gem records. |
| `sv_downloaded_audio_v1`: marked guide-ID string list. |
| `sv_last_synced_v1`: last sync timestamp. |
| `sv_pending_ops_v1`: timestamped local operation descriptions. |
| `sv_user_name_v1`, `sv_user_email_v1`: local account display values. |
| `sv_locale_v1`: selected language. |
| `sv_dark_mode_v1`: theme state. |
| `sv_lockout_until`, `sv_failed_attempts`: authentication lockout state. |

## 6.6 Online and Offline Data Flow

[DIAGRAM PLACEHOLDER – Online/Offline Architecture]

```mermaid
flowchart LR
    A[Flutter UI] --> B{Offline simulation or network}
    B -->|Online| C[External APIs]
    C --> D[Weather / AQI / Currency]
    B -->|Offline| E[Seed Data]
    B --> F[SharedPreferences Cache]
    C --> G[Parsed Live Result]
    E --> G
    F --> G
    G --> A
```

**Figure 6.1 – Online/offline architecture**

## 6.7 Data Synchronisation Mechanism

`SyncService.syncAll` checks the Open-Meteo weather endpoint. If `simulateOffline` is true, it returns offline immediately. Otherwise, successful live weather indicates the system is online. It loads pending operation strings, clears them, saves a timestamp and reports the number of pending operations as flushed.

This is a simulated queue synchronisation mechanism. There is no backend endpoint, HTTP POST, operation reconstruction or conflict resolution. The operation payload is stored only as text such as `createTrip:<id>`. Clearing the queue does not prove server persistence.

[DIAGRAM PLACEHOLDER – Synchronisation Flow]

```mermaid
sequenceDiagram
    participant UI as AppStateProvider
    participant SS as SyncService
    participant API as Open-Meteo
    participant DB as LocalDatabase
    UI->>SS: syncAll(simulateOffline)
    alt Simulated offline
        SS-->>UI: isOnline=false, no flush
    else Live check
        SS->>API: GET Colombo weather
        alt 200 / live response
            API-->>SS: weather JSON
            SS->>DB: load pending operation strings
            SS->>DB: clear pending operations
            SS->>DB: save last-synced timestamp
            SS-->>UI: isOnline=true, flushed count
        else failure or timeout
            API-->>SS: cached fallback
            SS-->>UI: isOnline=false, queue retained
        end
    end
```

**Figure 6.2 – Data synchronisation flow**

**Source file:** `lib/services/sync_service.dart`

```dart
final weather = await WeatherService.getCurrentWeather(
  6.9271,
  79.8612,
  cityHint: 'Colombo',
);
final isOnline = weather.isLive;

final pending = await db.loadPendingOps();
if (isOnline) {
  await db.savePendingOps([]);
  await db.saveLastSyncedAt(now);
  // The implementation records a successful connectivity check and
  // clears the local queue; it does not send records to a backend.
}
```

This implementation is suitable for demonstration of offline queue concepts, but not as a cloud-synchronisation guarantee.

## 6.8 Synchronisation Fields and Data Structures

The pending operation structure is a string with an ISO 8601 timestamp and description:

```text
2026-12-28T00:36:34.383::createTrip:<UUID>
```

Trips contain `pendingSync` and `updatedAt` fields. `syncNow` sets all in-memory trips to `pendingSync: false` after the weather-based online check. `pendingSync` is therefore a local UI/state flag, not server confirmation.

## 6.9 Network Connectivity Handling

Weather, AQI and currency methods catch exceptions, accept only HTTP 200 and return fallback objects. The map and external services remain dependent on network availability. No `connectivity_plus` package is used.

## 6.10 Error Handling

API methods return fallback values rather than throw for network or parsing failures. The weather and AQI fallback objects include `isLive: false`. JSON parsing failures in `LocalDatabase` cause fallback to seed data. Invalid trip JSON similarly falls back to initial trip records.

[SCREENSHOT PLACEHOLDER – Offline Sync Banner]

[SCREENSHOT PLACEHOLDER – Sync Logs]

**Caption:** Online/offline state, pending operation count and latest synchronisation logs.

<div style="page-break-after: always;"></div>

# Chapter 7 – API Implementation

## 7.1 API Overview

The application implements GET-style external API calls only. There are no remote POST, PUT, PATCH or DELETE calls. CRUD is local.

## 7.2 API Architecture

HTTP service classes receive optional `http.Client` objects for testability and otherwise create and close a client. Calls use `Uri.parse`, a six-second timeout and HTTP status-code validation.

## 7.3 API Endpoints

| Table 7.1 – Implemented external API endpoints |
|---|
| Weather: `https://api.open-meteo.com/v1/forecast?latitude={lat}&longitude={lon}&current_weather=true` |
| Air quality: `https://air-quality-api.open-meteo.com/v1/air-quality?latitude={lat}&longitude={lon}&current=us_aqi` |
| Currency: `https://api.frankfurter.app/latest?amount={amount}&from={from}&to={to}` |
| Map tiles: `https://tile.openstreetmap.org/{z}/{x}/{y}.png` |
| Google Maps directions: external URL with latitude/longitude query |

## 7.4 HTTP Request Methods

- GET: used by `WeatherService`, `LocalPulseService` and `CurrencyService`.
- POST: not implemented for a remote backend.
- PUT/PATCH: not implemented.
- DELETE: not implemented remotely.

## 7.5 GET Implementation

**Source file:** `lib/services/weather_service.dart`

```dart
final uri = Uri.parse(
  'https://api.open-meteo.com/v1/forecast'
  '?latitude=$lat&longitude=$lon&current_weather=true',
);
final res = await c.get(uri).timeout(const Duration(seconds: 6));
if (res.statusCode == 200) {
  final data = jsonDecode(res.body) as Map<String, dynamic>;
  final current = data['current_weather'] as Map<String, dynamic>;
}
```

The request sends coordinates and requests current weather. On success, temperature and WMO weather code are mapped to `tempC`, description and `WeatherKind`.

**Source file:** `lib/services/local_pulse_service.dart`

```dart
final res = await c.get(
  Uri.parse(
    'https://air-quality-api.open-meteo.com/v1/air-quality'
    '?latitude=$lat&longitude=$lon&current=us_aqi',
  ),
).timeout(const Duration(seconds: 6));
```

The response contains the current US AQI. It is classified as Good, Moderate or Caution.

**Source file:** `lib/screens/destination_detail_screen.dart`

```dart
final results = await Future.wait([
  WeatherService.getCurrentWeather(d.latitude, d.longitude, cityHint: d.city),
  LocalPulseService.getSafetySnapshot(d.latitude, d.longitude),
]);
```

`Future.wait` performs both requests concurrently and updates the detail screen together after both complete.

[SCREENSHOT PLACEHOLDER – API Weather Response]

[SCREENSHOT PLACEHOLDER – API Air Quality Response]

**Caption:** Live or cached weather/AQI values displayed in destination detail data.

## 7.6 POST Implementation

No remote POST implementation exists. Local operations are saved with `SharedPreferences.setString` or `setStringList`.

## 7.7 PUT/PATCH Implementation

No remote PUT or PATCH implementation exists. Trip updates replace list entries in memory and then save JSON locally.

**Source file:** `lib/providers/app_state_provider.dart`

```dart
Future<void> updateTrip(TripModel updated) async {
  _trips = _trips
      .map((t) => t.id == updated.id
          ? updated.copyWith(pendingSync: true, updatedAt: DateTime.now())
          : t)
      .toList();
  await _db.saveTrips(_trips);
  await _queueOp('updateTrip:${updated.id}');
  notifyListeners();
}
```

This is local in-place update semantics, not an HTTP PUT/PATCH.

## 7.8 DELETE Implementation

No remote DELETE endpoint exists. Local deletions filter the list and save it again.

```dart
Future<void> deleteTrip(String tripId) async {
  _trips = _trips.where((t) => t.id != tripId).toList();
  await _db.saveTrips(_trips);
  await _queueOp('deleteTrip:$tripId');
  notifyListeners();
}
```

## 7.9 JSON Request and Response Structures

The external services perform GET requests; JSON request bodies are not sent. Example weather response fields consumed by the project:

```json
{
  "current_weather": {
    "temperature": 28.4,
    "weathercode": 2
  }
}
```

Example AQI response:

```json
{
  "current": {
    "us_aqi": 34
  }
}
```

Example Frankfurter response:

```json
{
  "amount": 100,
  "from": "USD",
  "to": "EUR",
  "rates": {
    "EUR": 92.0
  }
}
```

The application only consumes fields required for its data models.

## 7.10 API Error Handling

`WeatherService`, `LocalPulseService` and `CurrencyService` catch exceptions, ignore non-200 statuses and use fallback values. There are no user-visible technical HTTP error messages; fallback values are used silently.

[DIAGRAM PLACEHOLDER – API Request Processing]

```mermaid
flowchart TD
    A[Service Call] --> B[Create Uri]
    B --> C[HTTP GET]
    C --> D{Status 200?}
    D -->|Yes| E[Decode JSON]
    E --> F{Required field valid?}
    F -->|Yes| G[Return Live Result]
    F -->|No| H[Return Fallback]
    D -->|No| H
    C -->|Timeout/Exception| H
```

**Figure 7.1 – External API request processing**

## 7.11 Network Request and Response Processing

The `http.Client` is closed if it was created inside the service. Live status is represented by `isLive: true`; weather/AQI/currency fallbacks set `isLive: false`. Screens can display cache labels or offline fallback values without crashing.

[SCREENSHOT PLACEHOLDER – Currency Live and Fallback Result]

**Caption:** Currency result and `isLive` state demonstrating live API or offline fallback.

<div style="page-break-after: always;"></div>

# Chapter 8 – Backend Integration

## 8.1 Backend Overview

The project does not include a dedicated backend server. There is no Firebase configuration, REST server repository, SQL database or remote API controller in the project folder. Backend integration is therefore limited to public HTTP services.

## 8.2 Backend Technology Used

The observed technologies are:

- Flutter/Dart client.
- SharedPreferences local key-value store.
- Open-Meteo APIs.
- Frankfurter API.
- OpenStreetMap tile server.

No server framework or database product is implemented.

## 8.3 Backend Architecture

[DIAGRAM PLACEHOLDER – Current Backend Integration Architecture]

```mermaid
flowchart TD
    A[Flutter Client] --> B[WeatherService]
    A --> C[LocalPulseService]
    A --> D[CurrencyService]
    B --> E[Open-Meteo Forecast API]
    C --> F[Open-Meteo Air Quality API]
    D --> G[Frankfurter API]
    A --> H[LocalDatabase]
    H --> I[SharedPreferences]
```

**Figure 8.1 – Current backend integration architecture**

## 8.4 Database Integration

The only database-like integration is `SharedPreferences`. It is a key-value store used for JSON strings and string lists. It is local to the installed application and can be removed or reset according to platform data rules.

[DIAGRAM PLACEHOLDER – Local Database Structure]

```mermaid
erDiagram
    TRIP {
        string id
        string title
        datetime startDate
        datetime endDate
        int travelers
        double budgetUsd
        string coverAsset
        bool pendingSync
    }
    ITINERARY_ITEM {
        string id
        int dayNumber
        string title
        bool isDone
    }
    EXPENSE_ENTRY {
        string id
        string title
        double amountUsd
        datetime date
    }
    JOURNAL_ENTRY {
        string id
        string title
        string note
        string mood
    }
    TRIP ||--o{ ITINERARY_ITEM : contains
    TRIP ||--o{ EXPENSE_ENTRY : contains
    TRIP ||--o{ JOURNAL_ENTRY : contains
```

**Figure 8.2 – Local persistence data structure**

## 8.5 Data Storage and Retrieval

Data classes implement `toJson` and `fromJson`. `LocalDatabase` wraps `SharedPreferences.getInstance`. Missing or corrupted data falls back to seed values. This is a defensive local data mechanism rather than database migration or relational integrity.

## 8.6 Communication Between Flutter and Backend

There is no custom Flutter-to-backend communication protocol. The HTTP package communicates only with public external services. Local actions communicate through providers and SharedPreferences.

## 8.7 Backend Data Flow

For live APIs, a screen requests a service, the service sends a GET request, JSON is decoded and a model/object is returned. For local data, a provider reads SharedPreferences through `LocalDatabase`, updates an in-memory list and saves JSON back.

## 8.8 Security and Error Handling

The public API calls have no API keys or sensitive credentials in the project. The authentication state is a local demonstration because passwords are not stored or remotely verified. LoginGuard limits local repeated failures. HTTPS is used for external API calls.

| Table 8.1 – Backend implementation status |
|---|
| Custom server: not present. |
| Cloud database: not present. |
| Remote authentication: not present. |
| Remote user registration: not present. |
| REST CRUD endpoint: not present. |
| External live API GET: implemented. |
| Local persistence: implemented with SharedPreferences. |
| Local sync queue: implemented in demonstration form. |

<div style="page-break-after: always;"></div>

# Chapter 9 – Third-Party Libraries and Packages

## 9.1 Introduction

The direct dependencies are declared in `pubspec.yaml`. Their versions and actual project usage are listed below.

## 9.2 Important Dependencies

The application uses ten direct runtime dependencies and two direct SDK dependencies, plus `flutter_test` and `flutter_lints` for development/testing.

## 9.3 Package-by-Package Explanation

| Table 9.1 – Direct dependencies |
|---|---:|---|---|
| Package | Declared version | Purpose | Actual usage |
| `provider` | ^6.1.2 | State management | `ChangeNotifierProvider`, `MultiProvider`, `watch/read/Consumer` patterns |
| `shared_preferences` | ^2.3.5 | Local key-value persistence | LocalDatabase, locale/theme providers and LoginGuard |
| `http` | ^1.2.2 | HTTP requests | Weather, air quality and currency GET calls |
| `intl` | ^0.20.2 | Date/formatting support | Package support available; date formatting is largely Dart/Material based |
| `equatable` | ^2.0.7 | Value equality | Trip, destination and community models |
| `uuid` | ^4.5.1 | Unique IDs | Trips and application community/trip records |
| `flutter_map` | ^7.0.2 | Map UI | OpenStreetMap map and markers |
| `latlong2` | ^0.9.1 | Coordinates | Destination latitude/longitude |
| `qr_flutter` | ^4.1.0 | QR rendering | Trip export QR dialog |
| `share_plus` | ^10.1.4 | Native sharing | Share destination details |
| `url_launcher` | ^6.3.1 | External URLs | Google Maps and external launch |
| `flutter_tts` | ^4.2.0 | Text-to-speech | Audio destination narration |
| `flutter_localizations` | SDK | Material localizations | Global localization delegates |
| `cupertino_icons` | ^1.0.8 | Cupertino icons | Project dependency; Cupertino icons are not the main UI icon set |

## 9.4 Purpose of Each Package

**Provider** is central to application state. `AppStateProvider` is created once and watched by several screens.

**SharedPreferences** is used as the local persistence implementation. It stores JSON and simple lists.

**HTTP** provides API requests and response handling. It is also testable through injected clients.

**Equatable** improves model equality, especially for immutable destination/trip data.

**UUID** prevents user-generated trip/community IDs from relying on manually repeated values.

**Flutter Map and Latlong2** provide a fully Flutter-based interactive map.

**QR Flutter** encodes a JSON trip summary in a displayed QR image.

**Share Plus** opens platform share dialogs.

**URL Launcher** opens Google Maps in an external application.

**Flutter TTS** converts destination text or scripts to speech.

**Intl** is included and resolved, although the report should not claim it is used for every date or number; many UI values use `toString`.

**Flutter Localizations** supplies Material and Cupertino localization delegates, while trilingual strings are mainly controlled by the custom `AppStrings` class.

## 9.5 Justification for Package Selection

The packages directly match the implemented requirements. Provider provides a lightweight state solution appropriate for the project scale. SharedPreferences suits demonstration-scale local data. HTTP is sufficient for small external GET calls. Flutter Map avoids platform-native map SDK configuration. QR, sharing and TTS packages provide direct platform features.

[SCREENSHOT PLACEHOLDER – pubspec.yaml Dependencies]

**Caption:** Direct dependencies and application asset declaration in `pubspec.yaml`.

<div style="page-break-after: always;"></div>

# Chapter 10 – UI/UX Design

## 10.1 Introduction

The interface uses Material 3, a warm Sri Lankan-inspired palette, rounded cards, clear iconography and full light/dark support. It is designed for mobile widths but remains usable on the project’s Flutter targets.

## 10.2 UI Design Principles

- Consistency: shared ThemeData controls cards, buttons and inputs.
- Recognition: icons accompany navigation and profile tools.
- Feedback: SnackBars, validation text and loading indicators are used.
- Offline clarity: sync banners identify simulated/live/offline state.
- Trilingual access: English, Sinhala and Tamil can be selected.
- Visual hierarchy: image-led destination cards precede compact information.

## 10.3 Colour Scheme

| Table 10.1 – Application colour palette |
|---|---|
| Emerald `#0F5C4D`: primary brand colour. |
| Emerald Light `#2E8573`: dark/highlight accent. |
| Emerald Dark `#083B31`: gradients and deep surfaces. |
| Saffron `#D4942A`: secondary accent and highlights. |
| Saffron Light `#F2C15A`: dark-mode/highlight variant. |
| Ocean `#147D8C`: tertiary information colour. |
| Terracotta `#B84A39`: travel/destination accent. |
| Light background `#F7F5F0`, surface `#FFFFFF`. |
| Dark background `#0B1614`, surface `#132420`. |

## 10.4 Typography

Material text styles are used. App bars use 20-point titles in code; hero text uses 24–32 pixel styles. The report itself would use Times New Roman when exported to a university document, but the Flutter app follows Material style and uses the platform font.

## 10.5 Iconography

Material Icons represent exploration, map, luggage, audio, community, profiles, weather, search and CRUD actions. Language chips use text rather than unfamiliar pictograms. Custom category icons appear in map markers.

## 10.6 Navigation Design

Bottom navigation contains five primary destinations. `IndexedStack` keeps screens alive. Secondary screens use `Navigator.push` cards and dialogs. The auth flow removes the onboarding/auth route with `pushReplacement` or `pushAndRemoveUntil`.

## 10.7 Screen Wireframes

[DIAGRAM PLACEHOLDER – Application Wireframe Summary]

```mermaid
flowchart TD
    A[Header] --> B[Hero/Banner]
    B --> C[Search]
    C --> D[Category Chips]
    D --> E[Destination Grid/List]
    E --> F[Bottom Navigation]
```

**Figure 10.1 – Home-screen wireframe structure**

[SCREENSHOT PLACEHOLDER – Home Screen Wireframe]

[SCREENSHOT PLACEHOLDER – Destination List Card Wireframe]

**Caption:** Simplified layout placeholders for the rendered interface.

## 10.8 Final Application Interfaces

[SCREENSHOT PLACEHOLDER – Final Explore Screen]

[SCREENSHOT PLACEHOLDER – Final Map Screen]

[SCREENSHOT PLACEHOLDER – Final Trip Planner]

[SCREENSHOT PLACEHOLDER – Final Trip Detail]

[SCREENSHOT PLACEHOLDER – Final Audio Guides Screen]

[SCREENSHOT PLACEHOLDER – Final Community Screen]

[SCREENSHOT PLACEHOLDER – Final Budget/Search Screen]

[SCREENSHOT PLACEHOLDER – Final Profile Screen]

**Caption:** Replace placeholders with screenshots of the actual application captured on a device or emulator.

## 10.9 Custom Components

The custom crest uses `CustomPainter` with no external image dependency for the brand mark. The charts use custom painting and category calculations from application data. The offline banner combines provider state and a sync action.

**Source file:** `lib/core/widgets/serendib_logo.dart`

```dart
class SerendibLogo extends StatelessWidget {
  final double size;
  final bool showWordmark;
  // The widget renders a custom crest with an optional text wordmark.
}
```

## 10.10 Responsive Design and Usability

The app uses `Expanded`, `ListView`, `SingleChildScrollView`, `SafeArea`, and flexible grid/list arrangements. Fixed card heights are used for image banners and previews, but most content is scrollable. Responsiveness is primarily vertical and was not measured across multiple device categories.

[SCREENSHOT PLACEHOLDER – Light Theme]

[SCREENSHOT PLACEHOLDER – Dark Theme]

[SCREENSHOT PLACEHOLDER – Sinhala Interface]

[SCREENSHOT PLACEHOLDER – Tamil Interface]

**Caption:** Replace with real screenshots demonstrating themes and localisation.

<div style="page-break-after: always;"></div>

# Chapter 11 – Testing and Test Cases

## 11.1 Introduction

Testing is based on actual project evidence. Static analysis and the existing Flutter test suite were executed in this environment. UI automation beyond the existing logo widget test was not executed.

## 11.2 Testing Objectives

- Verify assets and seed data.
- Verify trilingual values.
- Verify validators.
- Verify budget and listing calculations.
- Verify local-rule AI and currency fallback.
- Verify the custom logo widget.
- Identify unexecuted manual/API/UI scenarios as Not Tested.

## 11.3 Testing Approach

The project uses `flutter_test`, `SharedPreferences` mock values and `rootBundle` asset loading. `flutter analyze` returned no issues. `flutter test` passed all 13 tests.

## 11.4 Functional Testing

The test suite includes one widget test and several unit tests across:

- bundled image assets;
- trilingual destination names;
- AppStrings;
- password/email validation;
- budget allocation;
- deal detection;
- AI blueprint generation;
- language-specific responses;
- ETA guidance;
- offline currency conversion.

## 11.5 API Testing

Automated service tests were not found for live weather, AQI or Frankfurter calls. External API scenarios should therefore be marked Not Tested unless a real API test is executed later.

## 11.6 Offline Testing

No automated network-disconnection test was found. SharedPreferences mock setup exists, but the test suite does not currently test sync flow or persistence end-to-end. Offline simulation can be manually observed.

## 11.7 CRUD Testing

There are no dedicated automated tests for trip, review or reminder CRUD. Only the domain objects and seed data are partially tested.

## 11.8 UI Testing

One widget test verifies `SerendibLogo` rendering and visible wordmark text. Navigation, forms and individual screens do not have widget-test coverage in the current repository.

## 11.9 Test Case Results

| Table 11.1 – Test-case results |
|---|---|---|---|---|---|
| Test ID | Test Scenario | Input | Expected Result | Actual Result | Status |
| TC-01 | Bundled image asset loading | All seed-data image paths | Every asset loads | Test loaded 18 asset paths successfully | Pass |
| TC-02 | Trilingual destination names | 17 destination records | Every EN/SI/TA name is non-empty | Test passed | Pass |
| TC-03 | Trilingual AppStrings | EN/SI/TA codes | Correct navigation and fallback text | Test passed | Pass |
| TC-04 | Strong password validation | `Lanka2026` and invalid samples | Valid accepted; invalid rejected | Test passed | Pass |
| TC-05 | Email validation | Valid/invalid email values | Valid accepted; invalid rejected | Test passed | Pass |
| TC-06 | Budget optimisation | USD 1000, 5 days, 2 travellers | Allocated sum equals USD 1000 | Test passed | Pass |
| TC-07 | Deal detection | Seed travel listings | At least one transport deal found | Test passed | Pass |
| TC-08 | AI blueprint | Budget, 5 days, 2 travellers | Five itinerary entries and positive budget | Test passed | Pass |
| TC-09 | Local currency fallback | 10 USD to LKR | Live false and converted above 2500 | Test passed | Pass |
| TC-10 | Custom crest widget | `SerendibLogo` in test app | Wordmark “Serendib Vista” found | Test passed | Pass |

The following areas require manual testing and are currently recorded as Not Tested: live weather/AQI/currency API responses, weather and AQI network failure fallbacks, trip/review/expense/reminder CRUD, SharedPreferences restart persistence, offline sync simulation, authentication lockout, and full-screen language switching.

[SCREENSHOT PLACEHOLDER – Flutter Analyze Result]

[SCREENSHOT PLACEHOLDER – Flutter Test Passing Output]

[SCREENSHOT PLACEHOLDER – Manual Trip CRUD Evidence]

[SCREENSHOT PLACEHOLDER – Offline Sync Manual Evidence]

[SCREENSHOT PLACEHOLDER – Authentication Validation Evidence]

**Caption:** Replace placeholders with terminal, emulator or device evidence. Do not mark manual scenarios as passed until evidence is available.

<div style="page-break-after: always;"></div>

# Chapter 12 – Issues and Fixes

## 12.1 Introduction

This chapter distinguishes actual project limitations and implementation considerations from unsupported claims. The project contains no development issue log or Git history available in the project folder, so fixes are documented only where the source code demonstrates defensive or corrective behaviour.

## 12.2 Development Challenges

The application has three notable integration challenges:

1. Public network services can fail or become slow.
2. Multiple kinds of local data require consistent JSON persistence.
3. Offline/synchronisation status could be confused with real cloud synchronisation.

## 12.3 Technical Issues Encountered

The following are supported by source evidence:

- External API failures must not stop the UI.
- Corrupted SharedPreferences JSON must not stop startup.
- Missing Sinhala/Tamil destination text needs a fallback.
- Locale/theme values can be independently persisted.
- The audio service must handle unsupported TTS locales.

## 12.4 Causes of Issues

Network services require internet, may time out or may return non-200 responses. JSON in local storage can become invalid. Device TTS engines do not guarantee every locale. A UI-only offline flag cannot imply server availability.

## 12.5 Solutions Implemented

| Table 12.1 – Genuine issues and fixes |
|---|---|---|---|
| Issue | Cause | Solution | Current Status |
| API unavailable | No internet or timeout | Six-second timeout and fallback model values | Implemented |
| Weather status ambiguous | Live and fallback values | `isLive` boolean and cached wording | Implemented |
| Invalid local JSON | Old/corrupted SharedPreferences data | `try/catch` and seed fallback | Implemented |
| Missing destination trilingual fallback | Locale model JSON omitted Sinhala/Tamil | `fromJson` falls back to English | Implemented |
| Unsupported TTS locale | Device language pack unavailable | Return false and show fallback notice | Implemented |
| Repeated failed login | No rate limit | Five-attempt guard and five-minute lockout | Implemented |
| Sync claims could be misleading | No backend | Queue text stored locally and weather check used for connectivity; explicitly no remote transmission | Implemented with limitation |
| Screen asset missing | Platform cannot load asset | `errorBuilder` containers or fallback UI | Implemented |

**Example source fix:** `WeatherService` wraps HTTP and JSON processing in `try/catch/finally`, then returns `_offlineFallback(cityHint ?? '')`.

**Example source fix:** `LocalDatabase.loadTrips` decodes JSON inside `try/catch` and returns `SriLankaSeedData.initialTrips()` if it fails.

**Example source fix:** `AudioTourService` catches TTS initialization failures and `_ensureInit` falls back to English for unsupported Sinhala/Tamil locales.

## 12.6 Improvements and Lessons Learned

Important improvements would include replacing SharedPreferences JSON collections with a real database such as SQLite/Hive with schema migration, implementing a documented REST backend, transmitting real sync operation payloads and adding conflict resolution. The project would also benefit from automated service and CRUD tests, real device connectivity handling and downloadable audio assets.

<div style="page-break-after: always;"></div>

# Chapter 13 – Version Control and GitHub

## 13.1 Introduction

Version control status was checked on the project. The `serendib_vista` project folder is not inside an accessible Git repository in the current environment.

## 13.2 Git Version Control

No `.git` directory was detected from the project folder or accessible parent. Therefore, no verified branch or commit history can be reported.

## 13.3 GitHub Repository Structure

The README references a project but no repository URL is declared. The project structure available for this report is a Flutter application root with platform folders, assets, lib, test and build output.

## 13.4 Branch Management

No branch information is available. Branch management should be verified after Git initialisation and a remote repository is created.

## 13.5 Commit History

No commit history is available. Do not fabricate commit IDs, authors or dates.

[SCREENSHOT PLACEHOLDER – GitHub Repository]

[SCREENSHOT PLACEHOLDER – GitHub Branches]

[SCREENSHOT PLACEHOLDER – GitHub Commit History]

**Caption:** Insert repository, branch and commit screenshots after pushing the project to a verified GitHub repository.

## 13.6 Development Workflow

A suitable future workflow would be:

1. Create an initial repository commit.
2. Work on feature branches.
3. Run `flutter analyze` and `flutter test`.
4. Submit pull requests or merge reviewed changes.
5. Tag the coursework release.
6. Archive a release APK for evidence.

## 13.7 Repository Link

**Repository URL: [INSERT VERIFIED GITHUB URL]**

| Table 13.1 – Repository status |
|---|
| Git repository: not detected in `serendib_vista`. |
| GitHub remote: not declared or verified. |
| Current branch: not available. |
| Commit history: not available. |
| Release APK: present at `build/app/outputs/apk/release/app-release.apk`. |

[SCREENSHOT PLACEHOLDER – Release APK File]

**Caption:** Release APK generated in `build/app/outputs/apk/release/app-release.apk`.

<div style="page-break-after: always;"></div>

# Chapter 14 – Conclusion and References

## 14.1 Conclusion

Serendib Vista is a complete student-scale Flutter travel application that combines destination discovery, planning, community, budget and offline-oriented features. The implementation is based on `provider`, `shared_preferences`, `http`, `flutter_map`, `qr_flutter`, `share_plus`, `url_launcher` and `flutter_tts`.

The project achievements include a Material 3 interface, English/Sinhala/Tamil localisation, a five-screen navigation shell, interactive map, live and cached weather/AQI, local TTS narration, trip and itinerary CRUD, expense and journal management, AI-style blueprint generation, travel listings and custom UI components.

The project objectives are substantially addressed from the client-side perspective. It provides a coherent tourism information and travel planning experience. Destination, trip and community data are available locally and can survive app restarts through SharedPreferences.

However, the project should not be described as having a backend or cloud synchronisation. It has no project-owned server, database, remote authentication or remote CRUD endpoints. The offline queue is a demonstration mechanism based on operation descriptions and a live weather connectivity check. Downloaded audio IDs do not represent downloaded media files.

Future improvements should include a documented REST or GraphQL backend, server-side authentication, a relational or document database, real audio asset delivery, a real connectivity package, conflict-aware synchronization, encrypted sensitive preferences, remote image caching and automated integration tests.

The final report should replace every screenshot placeholder with real evidence, verify the GitHub repository and add the student name and ID before submission.

## 14.2 References

Flutter. (2026) *Flutter documentation*. Available at: https://docs.flutter.dev/ (Accessed: 28 December 2026).

Dart. (2026) *Dart programming language documentation*. Available at: https://dart.dev/guides (Accessed: 28 December 2026).

Provider. (2026) *provider: A recommended state management approach*. Available at: https://pub.dev/packages/provider (Accessed: 28 December 2026).

SharedPreferences. (2026) *shared_preferences package*. Available at: https://pub.dev/packages/shared_preferences (Accessed: 28 December 2026).

HTTP. (2026) *http package*. Available at: https://pub.dev/packages/http (Accessed: 28 December 2026).

Equatable. (2026) *equatable package*. Available at: https://pub.dev/packages/equatable (Accessed: 28 December 2026).

UUID. (2026) *uuid package*. Available at: https://pub.dev/packages/uuid (Accessed: 28 December 2026).

Flutter Map. (2026) *flutter_map package and documentation*. Available at: https://docs.fleaflet.dev/ (Accessed: 28 December 2026).

Latlong2. (2026) *latlong2 package*. Available at: https://pub.dev/packages/latlong2 (Accessed: 28 December 2026).

QR Flutter. (2026) *qr_flutter package*. Available at: https://pub.dev/packages/qr_flutter (Accessed: 28 December 2026).

Share Plus. (2026) *share_plus package*. Available at: https://pub.dev/packages/share_plus (Accessed: 28 December 2026).

URL Launcher. (2026) *url_launcher package*. Available at: https://pub.dev/packages/url_launcher (Accessed: 28 December 2026).

Flutter TTS. (2026) *flutter_tts package*. Available at: https://pub.dev/packages/flutter_tts (Accessed: 28 December 2026).

Open-Meteo. (2026) *Weather forecast API documentation*. Available at: https://open-meteo.com/en/docs (Accessed: 28 December 2026).

Open-Meteo. (2026) *Air quality API documentation*. Available at: https://open-meteo.com/en/docs/air-quality-api (Accessed: 28 December 2026).

Frankfurter. (2026) *Frankfurter exchange rate API*. Available at: https://www.frankfurter.app/docs/ (Accessed: 28 December 2026).

OpenStreetMap. (2026) *OpenStreetMap tile usage policy and documentation*. Available at: https://operations.osmfoundation.org/policies/tiles/ (Accessed: 28 December 2026).

Google. (2026) *Google Maps URLs API*. Available at: https://developers.google.com/maps/documentation/urls/get-started (Accessed: 28 December 2026).

Wikimedia Commons. (2026) *Sri Lanka image attributions and source media*. Attribution information is maintained in `assets/images/ATTRIBUTION.md`.

## Appendix A – Report Completion Checklist

- [x] Chapter 1 cover page
- [x] Chapter 2 table of contents and figure/table lists
- [x] Chapters 3–14 in required order
- [x] Required subheadings included
- [x] Source-backed code snippets
- [x] Mermaid diagrams
- [x] Screenshot placeholders
- [x] Test cases
- [x] Genuine issue analysis
- [x] Git status and repository placeholder
- [x] Harvard-style references
- [ ] Student name and ID
- [ ] GitHub repository URL
- [ ] Real application screenshots
- [ ] Real testing evidence for Not Tested cases

