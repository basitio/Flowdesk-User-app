 # User app
 # TikTok Automation Platform — Complete Documentation

## Table of Contents

1. [Project Overview](#1-project-overview)
2. [Technology Stack](#2-technology-stack)
3. [Setup & Running](#3-setup--running)
4. [Complete File Tree](#4-complete-file-tree)
5. [Architecture](#5-architecture)
6. [Data Models Reference](#6-data-models-reference)
7. [State Management (AppProvider)](#7-state-management-appprovider)
8. [Route Map](#8-route-map)
9. [Screen-by-Screen Guide](#9-screen-by-screen-guide)
10. [Reusable Widget Catalog](#10-reusable-widget-catalog)
11. [Core Workflows](#11-core-workflows)
12. [Design System](#12-design-system)
13. [Mock Data](#13-mock-data)
14. [Admin Design Prototypes](#14-admin-design-prototypes)
15. [Backend Integration Guide](#15-backend-integration-guide)
16. [Developer Guidelines](#16-developer-guidelines)
17. [Testing](#17-testing)

---

## 1. Project Overview

This repository contains **two projects** that represent two sides of the same TikTok Automation platform:

### Project A: TikTok Student Portal (`tiktok_student_portal/`)
A **Flutter cross-platform mobile/web application** for students participating in a TikTok automation program. Students can upload TikTok video links, track earnings through payment cycles, monitor video performance, view analytics reports, and manage their profile.

- **Platforms:** Android, iOS, Web, Windows, macOS, Linux
- **Target user:** Students / content creators
- **State:** Functional with mock data, ready for backend integration
- **Design system name:** "Academic Pulse"

### Project B: Admin Dashboard Design Prototypes (`stitch_tiktok_automation_admin_dashboard/`)
A collection of **static HTML/Tailwind CSS design prototypes** for the admin/management version of the same platform. These are visual mockups that served as design references for building the student Flutter app.

- **Platform:** Web (static HTML)
- **Target user:** Admin / management
- **State:** Static visual prototypes only (no backend logic)
- **Includes:** Full design system specification (`DESIGN.md`)

---

## 2. Technology Stack

### Flutter App (Student Portal)

| Technology | Version | Purpose |
|---|---|---|
| Flutter | 3.x (SDK >=3.0.0) | Cross-platform UI framework |
| Dart | >=3.0.0 <4.0.0 | Programming language |
| **provider** | ^6.1.0 | State management via ChangeNotifier |
| **go_router** | ^13.0.0 | Declarative routing with auth redirect |
| **fl_chart** | ^0.68.0 | Line charts, bar charts |
| **flutter_animate** | ^4.3.0 | UI animations (fade, slide, shimmer) |
| **google_fonts** | ^6.1.0 | Poppins font family |
| **url_launcher** | ^6.2.0 | Open TikTok links externally |
| **cached_network_image** | ^3.3.0 | Network image caching |
| **intl** | ^0.19.0 | Date/number formatting |
| **flutter_test** | bundled | Widget testing |
| **flutter_lints** | ^3.0.0 | Code quality rules |

### Admin Dashboard (HTML Prototypes)

| Technology | Purpose |
|---|---|
| HTML5 | Page structure |
| Tailwind CSS (CDN) | Utility-first CSS styling |
| Google Fonts Poppins | Typography (matches Flutter app) |
| Material Symbols | Icon set (outlined & filled) |
| AIDA-generated images | Placeholder images for UI mockups |

---

## 3. Setup & Running

### Prerequisites
- Flutter SDK >= 3.0.0 (stable channel)
- Dart SDK >= 3.0.0 (bundled with Flutter)
- A code editor (VS Code, Android Studio, or IntelliJ)

### Steps

```bash
# 1. Navigate to the Flutter project
cd tiktok_student_portal

# 2. Install dependencies
flutter pub get

# 3. Run on a specific platform
flutter run               # Auto-selects connected device
flutter run -d chrome     # Web
flutter run -d windows    # Windows desktop
flutter run -d android    # Android device/emulator

# 4. Run analyzer
flutter analyze

# 5. Run tests
flutter test
```

### Platform-Specific Notes
- **Web:** Run with `flutter run -d chrome`. PWA support included (`manifest.json`).
- **Android:** Ensure an emulator or device is connected.
- **iOS:** Requires macOS with Xcode. Run `cd ios && pod install` first if CocoaPods issues arise.
- **Windows/macOS/Linux:** Desktop support is configured but may need additional setup on first run.

---

## 4. Complete File Tree

```
User app/
│
├── DOCUMENTATION.md                    # This file
│
├── tiktok_student_portal/              # ★ FLUTTER APP (Student Portal)
│   ├── pubspec.yaml                    # Project config & dependencies
│   ├── analysis_options.yaml           # Dart analyzer/linter config (flutter_lints)
│   ├── ARCHITECTURE.md                 # Pre-existing architecture doc
│   ├── README.md                       # Default Flutter readme
│   │
│   ├── lib/                            # ★ MAIN APPLICATION SOURCE
│   │   ├── main.dart                   # Entry point: ChangeNotifierProvider + MaterialApp.router
│   │   │
│   │   ├── core/                       # Global config, themes, providers
│   │   │   ├── app_colors.dart         # 55+ color constants (primary, status, niche, chart)
│   │   │   ├── app_text_styles.dart    # 12 Poppins text styles (heading, title, body, etc.)
│   │   │   ├── app_theme.dart          # Material 3 ThemeData (cards, inputs, scaffold)
│   │   │   ├── app_router.dart         # go_router config with auth redirect logic
│   │   │   └── app_provider.dart       # Global state: auth, videos, upload, filtering
│   │   │
│   │   ├── models/
│   │   │   └── app_models.dart         # All data models & enums (NicheType, VideoModel, etc.)
│   │   │
│   │   ├── mock_data/
│   │   │   └── mock_data.dart          # 3 payment cycles, 33 videos, chart data, student info
│   │   │
│   │   ├── widgets/                    # Reusable shared widgets
│   │   │   ├── app_shell.dart          # Bottom navigation shell (5 tabs, animated indicator)
│   │   │   ├── app_top_bar.dart        # App bar: menu + "Creator Hub" title + avatar/logout
│   │   │   └── shared_widgets.dart     # 8 reusable components (NicheBadgeChip, StatusBadge, etc.)
│   │   │
│   │   └── features/                   # Feature modules (Clean Architecture)
│   │       ├── auth/
│   │       │   └── login_screen.dart   # Login: email/password, remember me, simulated auth
│   │       ├── home/
│   │       │   └── home_screen.dart    # Dashboard: streak, cycle card, stats, chart, recent
│   │       ├── upload/
│   │       │   └── upload_screen.dart  # 3-step upload: niche → link → summary + submit
│   │       ├── videos/
│   │       │   └── videos_screen.dart  # Video library: niche filters, cycle filter, grouped list
│   │       ├── payments/
│   │       │   └── payments_screen.dart # Payment center: hero card, stats, cycle history
│   │       └── reports/
│   │           └── reports_screen.dart  # Analytics: progress, streak, heatmap, bar chart
│   │
│   ├── test/
│   │   └── widget_test.dart            # Basic stub test (needs updating for real tests)
│   │
│   ├── android/                        # Android native platform (Gradle Kotlin DSL)
│   ├── ios/                            # iOS native platform (Swift/Obj-C)
│   ├── web/                            # Web platform (index.html, PWA manifest.json)
│   ├── linux/                          # Linux desktop platform
│   ├── macos/                          # macOS desktop platform
│   └── windows/                        # Windows desktop platform
│
└── stitch_tiktok_automation_admin_dashboard (3)/  # ★ ADMIN DESIGN PROTOTYPES
    └── stitch_tiktok_automation_admin_dashboard/
        ├── academic_pulse/
        │   └── DESIGN.md               # Full design system specification (169 lines)
        │
        ├── login_tiktok_student_portal/
        │   ├── code.html               # Login screen design mockup
        │   └── screen.png              # Screenshot preview
        │
        ├── home_tiktok_student_portal/
        │   ├── code.html               # Dashboard screen design mockup
        │   └── screen.png              # Screenshot preview
        │
        ├── upload_tiktok_student_portal/
        │   ├── code.html               # Upload screen design mockup
        │   └── screen.png              # Screenshot preview
        │
        ├── my_videos_tiktok_student_portal/
        │   ├── code.html               # Videos screen design mockup
        │   └── screen.png              # Screenshot preview
        │
        ├── payments_tiktok_student_portal/
        │   ├── code.html               # Payments screen design mockup
        │   └── screen.png              # Screenshot preview
        │
        └── reports_tiktok_student_portal/
            ├── code.html               # Reports screen design mockup
            └── screen.png              # Screenshot preview
```

---

## 5. Architecture

The Flutter app follows a **Feature-Based Clean Architecture** pattern:

```
┌─────────────────────────────────────────────────────────┐
│                    main.dart                            │
│   Entry point: sets up Provider + MaterialApp.router    │
├─────────────────────────────────────────────────────────┤
│                     core/                               │
│   app_colors.dart   app_text_styles.dart                │
│   app_theme.dart    app_router.dart   app_provider.dart │
├─────────────────────────────────────────────────────────┤
│                     models/                             │
│   app_models.dart  (StudentModel, VideoModel, etc.)     │
├─────────────────────────────────────────────────────────┤
│                    mock_data/                           │
│   mock_data.dart   (static test data)                   │
├─────────────────────────────────────────────────────────┤
│                     widgets/                            │
│   app_shell.dart    app_top_bar.dart                    │
│   shared_widgets.dart  (8 reusable components)          │
├─────────────────────────────────────────────────────────┤
│                    features/                            │
│   auth/   home/   upload/   videos/   payments/  reports/│
├─────────────────────────────────────────────────────────┤
│                     test/                               │
│   widget_test.dart                                      │
└─────────────────────────────────────────────────────────┘
```

### Data Flow

```
User Action → Screen Widget → context.read/watch<AppProvider>()
                                    ↓
                            AppProvider (ChangeNotifier)
                                    ↓
                            Models (StudentModel, etc.)
                                    ↓
                            MockData (or future API)
                                    ↓
                        notifyListeners() → UI rebuilds
```

### Key Architectural Decisions
- **Provider** over Riverpod/Bloc — simpler for a portfolio project with moderate state complexity
- **go_router** ShellRoute — enables persistent bottom navigation while swapping child pages
- **Feature folders** — each screen is self-contained, avoiding cross-feature coupling
- **Mock data** — allows full UI development without a backend; replace only `AppProvider` when integrating

---

## 6. Data Models Reference

All models are defined in `lib/models/app_models.dart`.

### Enums

```dart
enum NicheType {
  math, science, history, literature, tech, food,
  lifestyle, education, technology, finance, english
}

enum VideoStatus { paid, pending, underReview, approved, rejected }

enum PaymentCycleStatus { paid, pending, processing }
```

### NicheInfo

Maps each `NicheType` to display properties:

| Field | Type | Description |
|---|---|---|
| `name` | `String` | Display name (e.g., "Math") |
| `color` | `Color` | Brand color for the niche |
| `bgColor` | `Color` | Light background tint |
| `icon` | `String` | Emoji/unicode icon (e.g., "Σ") |

Available via `nicheInfoMap[NicheType.tech]`.

### VideoModel

| Field | Type | Default | Description |
|---|---|---|---|
| `id` | `String` | — | Unique identifier |
| `niche` | `NicheType` | — | Content category |
| `link` | `String` | — | TikTok video URL |
| `dateTime` | `DateTime` | — | Upload timestamp |
| `status` | `VideoStatus` | — | Payment/review status |
| `amount` | `int` | `100` | Reward per video (PKR) |
| `title` | `String?` | — | Video title |

### PaymentCycleModel

| Field | Type | Description |
|---|---|---|
| `id` | `String` | Unique identifier |
| `startDate` | `DateTime` | Cycle start |
| `endDate` | `DateTime` | Cycle end |
| `videoCount` | `int` | Number of videos submitted |
| `totalAmount` | `int` | Total earnings (PKR) |
| `status` | `PaymentCycleStatus` | paid / processing / pending |
| `proofUrl` | `String?` | Payment proof image URL |
| `videoIds` | `List<String>` | IDs of videos in this cycle |

Has `copyWith()` method for immutable updates.

### StudentModel

| Field | Type | Description |
|---|---|---|
| `name` | `String` | Full name |
| `avatarInitials` | `String` | Initials for avatar circle |
| `nicheVideos` | `List<NicheVideoCount>` | Video count per niche |
| `streakDays` | `int` | Current upload streak |
| `paymentCycles` | `List<PaymentCycleModel>` | All cycles |

Computed getters:
- `totalVideos` — sum of all cycle video counts
- `paidVideos` — sum from paid cycles only
- `pendingVideos` — sum from non-paid cycles
- `totalEarnings` — sum of all cycle amounts
- `totalReceived` — sum from paid cycles
- `totalPending` — sum from non-paid cycles

Has `copyWith()` method.

### Supporting Models

| Model | Fields | Purpose |
|---|---|---|
| `NicheVideoCount` | `niche`, `count` | Per-niche video tally |
| `NichePerformance` | `niche`, `videoCount`, `earnings`, `progress` | Analytics data |
| `RecentSubmission` | `title`, `timeAgo`, `niche`, `status`, `thumbnailUrl` | Dashboard feed |

---

## 7. State Management (AppProvider)

**File:** `lib/core/app_provider.dart`

Extends `ChangeNotifier`. A single global provider manages all application state.

### Properties

| Property | Type | Mutable | Description |
|---|---|---|---|
| `isLoggedIn` | `bool` | getter | Authentication state |
| `student` | `StudentModel` | getter | Current student data |
| `allVideos` | `List<VideoModel>` | getter | Complete video list |
| `selectedNicheFilter` | `NicheType?` | getter | Active niche filter |
| `selectedCycleId` | `String?` | getter | Active cycle filter |
| `selectedUploadNiche` | `NicheType?` | getter | Niche selected for upload |
| `uploadLink` | `String` | getter | TikTok link entered for upload |
| `isLoading` | `bool` | getter | Upload in progress flag |

### Computed Getters

| Getter | Return Type | Description |
|---|---|---|
| `currentCycle` | `PaymentCycleModel?` | Finds the latest pending/processing cycle, or last cycle as fallback |
| `filteredVideos` | `List<VideoModel>` | Applies niche filter + cycle filter to `_allVideos` |
| `videosByDate` | `Map<String, List<VideoModel>>` | Groups filtered videos by formatted date string (e.g., "Oct 25, 2023") |

### Methods

| Method | Parameters | Description |
|---|---|---|
| `login()` | none | Sets `_isLoggedIn = true`, notifies listeners |
| `logout()` | none | Sets `_isLoggedIn = false`, notifies listeners |
| `setNicheFilter()` | `NicheType?` | Sets/clears niche filter |
| `setCycleIdFilter()` | `String?` | Sets/clears cycle filter |
| `clearAllFilters()` | none | Clears both niche and cycle filters |
| `selectUploadNiche()` | `NicheType` | Sets the upload niche |
| `setUploadLink()` | `String` | Sets the upload link |
| `submitUpload()` | none | Creates VideoModel, prepends to list, updates current cycle. 800ms simulated delay |
| `resetUploadForm()` | none | Clears upload niche and link |

### Usage Pattern

```dart
// For reactive UI updates (rebuilds on change):
final provider = context.watch<AppProvider>();

// For one-time actions (button clicks, etc.):
context.read<AppProvider>().login();
```

---

## 8. Route Map

**File:** `lib/core/app_router.dart`

### go_router Configuration

```dart
GoRouter(
  initialLocation: '/login',
  refreshListenable: provider,
  redirect: (context, state) {
    if (!isLoggedIn && state.uri != '/login') return '/login';
    if (isLoggedIn && state.uri == '/login') return '/home';
    return null;
  },
  routes: [
    GoRoute(path: '/login', ...),        // No shell (full screen)
    ShellRoute(                           // Bottom nav wrapper
      builder: AppShell(child: child),
      routes: [
        GoRoute(path: '/home', ...),
        GoRoute(path: '/upload', ...),
        GoRoute(path: '/videos', ...),
        GoRoute(path: '/payments', ...),
        GoRoute(path: '/reports', ...),
      ],
    ),
  ],
)
```

### Auth Guard Logic

| User State | Current Path | Redirect To |
|---|---|---|
| Not logged in | `/login` | — (no redirect) |
| Not logged in | Anything else | `/login` |
| Logged in | `/login` | `/home` |
| Logged in | `/home`, `/upload`, etc. | — (no redirect) |

### Route Table

| Path | Screen | In Shell? | Notes |
|---|---|---|---|
| `/login` | `LoginScreen` | No | Full-screen, no bottom nav |
| `/home` | `HomeScreen` | Yes | Default post-login landing |
| `/upload` | `UploadScreen` | Yes | 3-step upload wizard |
| `/videos` | `VideosScreen` | Yes | Filtered video library |
| `/payments` | `PaymentsScreen` | Yes | Payment cycles & earnings |
| `/reports` | `ReportsScreen` | Yes | Analytics & charts |

---

## 9. Screen-by-Screen Guide

### 9.1 Login Screen (`lib/features/auth/login_screen.dart`)

| Aspect | Details |
|---|---|
| **State** | StatefulWidget (local form state) |
| **Layout** | Full-screen with centered card + decorative images |
| **Fields** | Email (underline style, mail icon), Password (lock icon, show/hide toggle) |
| **Features** | "Remember me" checkbox, "Forgot?" link, "New student? Request Access" |
| **Auth** | Simulated 1.2s delay → calls `provider.login()` + `context.go('/home')` |
| **Visual** | Purple school icon logo, grayscale bento grid images, footer copyright |

### 9.2 Home Screen (`lib/features/home/home_screen.dart`)

| Aspect | Details |
|---|---|
| **Layout** | Scrollable dashboard with animated entries |
| **Sections** | Welcome greeting → Streak banner → Current cycle card → Stats grid → Upload frequency chart → Recent submissions |
| **Streak** | Gradient purple banner with fire emoji, shimmer animation via flutter_animate |
| **Cycle Card** | Progress bar (% completion), "X days remaining", current earnings |
| **Stats** | Total Videos + Earnings (PKR) using `SummaryStatCard` with count-up animation |
| **Chart** | `fl_chart` LineChart showing 7-day upload frequency |
| **Recent** | Top 3 videos with title, time ago, niche badge, status badge |
| **Refresh** | Pull-to-refresh with 600ms simulated delay |

### 9.3 Upload Screen (`lib/features/upload/upload_screen.dart`)

| Aspect | Details |
|---|---|
| **Type** | StatefulWidget (local niche selection + link controller) |
| **Step 1** | 2-column grid of 11 niche options with emoji icons |
| **Step 2** | Text field with Paste button (reads clipboard via `Clipboard.getData`) |
| **Step 3** | Summary preview: niche badge, date/time, thumbnail, status (Pending) |
| **Submit** | Calls `provider.submitUpload()`, shows success dialog with check animation |
| **Validation** | Upload button enabled only when niche + link are filled |
| **Post-upload** | Success dialog + form reset |

### 9.4 Videos Screen (`lib/features/videos/videos_screen.dart`)

| Aspect | Details |
|---|---|
| **Filter Tabs** | Horizontal scroll: All Niches, Tech, Food, Lifestyle, Math, Science, Education |
| **Cycle Filter** | Bottom sheet with cycle date ranges, calls `setCycleIdFilter()` |
| **Video List** | Grouped by date headers, each card shows niche badge, clickable TikTok link (via `url_launcher`), time |
| **Empty State** | "No videos match your filters" with "Upload Now" prompt |
| **Refresh** | Pull-to-refresh |

### 9.5 Payments Screen (`lib/features/payments/payments_screen.dart`)

| Aspect | Details |
|---|---|
| **Hero Card** | Gradient purple, "Total Lifetime Earnings" with count-up animation |
| **Stat Cards** | Total Received (green) + Total Pending (amber) side by side |
| **Current Cycle** | Info bar showing cycle dates and status |
| **History List** | Payment cycles in reverse chronological order: date range, video count, PKR amount, status badge |
| **Proof Modal** | Tapping a paid cycle opens dialog with proof image |

### 9.6 Reports Screen (`lib/features/reports/reports_screen.dart`)

| Aspect | Details |
|---|---|
| **Header** | "Performance Reports" with subtitle |
| **Cycle Progress** | Videos submitted / target, progress bar with shimmer |
| **Stat Row** | Current Streak (days) + Total Paid Videos |
| **Highlight Card** | "Avg Videos/Week" with gradient indigo background |
| **Heatmap** | 30-day upload activity grid (10 columns, color intensity: gray → light purple → dark purple) |
| **Bar Chart** | 6-month earnings trend (Jun–Nov) using `fl_chart` BarChart |
| **Refresh** | Pull-to-refresh |

---

## 10. Reusable Widget Catalog

All widgets are in `lib/widgets/`. Shared components are in `shared_widgets.dart`.

### AppShell (`app_shell.dart`)
- **Type:** StatefulWidget (with `_AppShellState`)
- **Purpose:** Bottom navigation scaffold with 5 tabs
- **Tabs:** Home, Upload, Videos, Payments, Reports
- **Behavior:** Animated active pill indicator (purple filled), synced via `GoRouterState`
- **Styling:** White background, top shadow, 8px horizontal padding, SafeArea

### AppTopBar (`app_top_bar.dart`)
- **Type:** StatelessWidget implementing `PreferredSizeWidget` (height: 70)
- **Content:** Menu icon (left), "Creator Hub" title (center, purple), avatar circle with initials (right)
- **Avatar:** 40px circle, primaryLight background, shows `student.avatarInitials`
- **Menu:** `PopupMenuButton` with red "Logout" option that calls `provider.logout()`
- **Usage:** Used as `appBar` on all main screens

### NicheBadgeChip (`shared_widgets.dart`)
- **Props:** `niche` (NicheType), `large` (bool, default false)
- **Visual:** Pill-shaped chip with niche's `bgColor`, uppercase name text in niche `color`
- **Sizes:** small = 10px text / 4px vertical padding, large = 12px text / 6px padding

### StatusBadge (`shared_widgets.dart`)
- **Props:** `status` (VideoStatus)
- **Visual:** Color-coded pill with icon + label:
  - `paid` — green bg, check icon, "Paid"
  - `pending` — amber bg, clock icon, "Pending"
  - `underReview` — blue bg, search icon, "Under Review"
  - `approved` — green bg, check_circle icon, "Approved"
  - `rejected` — red bg, cancel icon, "Rejected"

### SectionTitle (`shared_widgets.dart`)
- **Props:** `title` (String), `actionLabel` (String?), `onAction` (VoidCallback?)
- **Visual:** 18px bold title (left) + optional purple action link (right)

### SummaryStatCard (`shared_widgets.dart`)
- **Type:** StatefulWidget with `SingleTickerProviderStateMixin`
- **Props:** icon, label, value, prefix, subLabel, iconBg, iconColor, cardBg, valueColor, animDelay
- **Animation:** FadeIn + SlideUp (0.3 offset) over 500ms, delayed by `animDelay`
- **Content:** Square icon container (36x36, 10px radius) → label → CountUpText → subLabel
- **Use case:** Dashboard stat cards (Total Videos, Earnings, etc.)

### CountUpText (`shared_widgets.dart`)
- **Props:** `value` (int), `style`, `prefix` (String), `suffix` (String), `duration` (1s default)
- **Behavior:** `TweenAnimationBuilder` from 0 → value with easeOut curve; comma-formatted output

### HeatmapGrid (`shared_widgets.dart`)
- **Props:** `data` (List<int>, 30 values)
- **Visual:** 10-column GridView, each cell colored by value:
  - 0 = light gray, 1 = light purple, 2 = medium purple, 3+ = dark purple (#4800B2)
- **Animation:** Cells fade in with staggered delay (300ms + 20ms per index)

### AchievementCard (`shared_widgets.dart`)
- **Type:** StatefulWidget with `SingleTickerProviderStateMixin`
- **Props:** icon, label, unlocked, iconColor, iconBg, borderColor
- **Animation:** Elastic scale bounce (0.8→1.0, 600ms) when unlocking
- **Visual:** Locked items are 50% opacity; unlocked items have full color + border

### NichePerformanceCard (`shared_widgets.dart`)
- **Props:** niche, videoCount, earnings, progress (double 0.0–1.0)
- **Visual:** Icon container (44x44, 12px radius) → name + "X Videos" → PKR amount + animated progress bar
- **Formatting:** Custom comma-formatter for PKR amounts

---

## 11. Core Workflows

### 11.1 Authentication Flow

```
App launches (initialLocation: /login)
         │
         ▼
    LoginScreen shown
         │
    User enters email + password
         │
         ▼
    "Sign In" tapped
         │
    Simulated 1.2s delay
         │
         ▼
    provider.login() → _isLoggedIn = true → notifyListeners()
         │
    go_router redirect fires: isLoggedIn + on /login → redirect to /home
         │
         ▼
    ShellRoute activates → AppShell (bottom nav) wraps HomeScreen
```

### 11.2 Video Upload Flow

```
User taps "Upload" tab → UploadScreen (3 steps)
         │
    Step 1: Select a Niche from 2-column grid
         │
         ▼
    Step 2: Paste or type TikTok link (with clipboard Paste button)
         │
         ▼
    Step 3: Summary preview appears (niche badge, link, date/time)
         │
    "Upload" button tapped
         │
         ▼
    provider.submitUpload():
      1. Creates VideoModel(id: 'new_{timestamp}', ...)
      2. Prepends to _allVideos
      3. Updates currentCycle: +1 videoCount, +100 totalAmount
      4. Uses copyWith() for immutable update
      5. 800ms simulated delay
         │
         ▼
    Success dialog with check mark animation
    Form resets via resetUploadForm()
```

### 11.3 Payment Cycle Flow

```
Admin creates cycles (mock data: 3 cycles)
         │
    Student submits videos → videos assigned to current pending/processing cycle
         │
         ▼
    Cycle ends → admin marks as "paid" with proof image
         │
         ▼
    PaymentsScreen shows:
      - Lifetime earnings (all cycles sum)
      - Received (paid cycles sum)
      - Pending (non-paid cycles sum)
      - Each cycle with status + amount
      - Tap paid cycle → modal with proof image
```

### 11.4 Video Filtering Flow

```
VideosScreen renders
         │
    Niche filter tabs (horizontal scroll)
    │  Tapping a niche → provider.setNicheFilter(niche)
    │  → filteredVideos recomputes → videosByDate regroups → UI rebuilds
    │
    Cycle filter dropdown (bottom sheet)
    │  Selecting a cycle → provider.setCycleIdFilter(cycleId)
    │  → filteredVideos filters by matching videoIds → UI rebuilds
    │
    Filters can stack (niche AND cycle simultaneously)
    Clear all → provider.clearAllFilters()
```

---

## 12. Design System

**Design System Name:** "Academic Pulse"
**Brand Personality:** Scholarly yet kinetic, Corporate/Modern, mobile-first
**Font:** Poppins (Google Fonts) — used exclusively throughout both projects

### Colors

Defined in `lib/core/app_colors.dart`. Referenced as static consts on `AppColors`.

| Category | Colors | Usage |
|---|---|---|
| **Primary** | `#4800B2` (deep purple), `#7C3AED` (light), `#EDE8FF` (container) | Navigation, primary buttons, key accents |
| **Accent** | `#006A60` (teal), `#B45309` (amber) | Secondary actions, notifications |
| **Background** | `#F4F5F9` (light gray), `#FFFFFF` (surface) | Scaffold, cards |
| **Text** | `#191C1D` (primary), `#494456` (secondary), `#7A7488` (tertiary) | Content hierarchy |
| **Status** | Green: `#E1F5EE` bg / `#006A60` text | Paid, Approved |
| | Amber: `#FAEEDA` bg / `#B45309` text | Pending |
| | Blue: `#EFF6FF` bg / `#2563EB` text | Under Review |
| | Red: `#FEE2E2` bg / `#DC2626` text | Rejected |
| **Chart** | `#4DD0E1` (teal light), `#006A60` (teal dark), `#00BCD4` (cyan) | fl_chart colors |

#### Niche Colors

| Niche | Color | Background |
|---|---|---|
| Math / Tech | `#7F77DD` | `#EEEDFE` |
| Science / Food | `#1D9E75` | `#E1F5EE` |
| History / Lifestyle | `#BA7517` | `#FAEEDA` |
| Literature / English / Technology | `#2563EB` | `#EFF6FF` |
| Education | `#4800B2` | `#EDE8FF` |
| Finance | `#16A34A` | `#F0FDF4` |

### Typography

Defined in `lib/core/app_text_styles.dart`. All use `GoogleFonts.poppins()`.

| Style | Size | Weight | Color | Use |
|---|---|---|---|---|
| `heading` | 22 | 700 | textPrimary | Screen titles |
| `title` | 18 | 600 | textPrimary | Section headers |
| `body` | 14 | 400 | textPrimary | Paragraphs, content |
| `caption` | 12 | 400 | textTertiary | Subtitles, metadata |
| `label` | 11 | 500 | textSecondary | Small labels |
| `semiBold16` | 16 | 600 | textPrimary | Card titles |
| `bold28` | 28 | 700 | textPrimary | Large numbers |
| `bold32` | 32 | 700 | white | Hero earnings |
| `bold24` | 24 | 700 | primary | Section highlights |
| `bold20` | 20 | 700 | textPrimary | Mid-level headers |
| `semiBold14` | 14 | 600 | textPrimary | Button text |
| `semiBold12` | 12 | 600 | textSecondary | Chip labels |
| `bold15` | 15 | 700 | textPrimary | Card values |

### Theme Configuration

Defined in `lib/core/app_theme.dart`. Uses Material 3.

| Component | Properties |
|---|---|
| **Card** | White bg, 0 elevation, 14px radius, 1px border (`#E0DDE9`) |
| **Input** | Filled white, 12px radius, 2px purple border on focus |
| **Scaffold** | `#F4F5F9` background |
| **AppBar** | White bg, 0 elevation, transparent surface tint |

### Shapes & Spacing (from DESIGN.md)

| Token | Value |
|---|---|
| Button radius | 8px (0.5rem) |
| Card radius | 16px (1rem) |
| Chip radius | Pill (9999px) |
| Input radius | 8px (0.5rem) |
| Page margin | 16px |
| Card padding | 16px |
| Vertical stack | 8px / 16px / 24px |
| Grid gutter | 12px |

---

## 13. Mock Data

**File:** `lib/mock_data/mock_data.dart`

All data is static and loaded at app startup into `AppProvider`. Replace `MockData` calls in `AppProvider` when connecting a real backend.

### Student

- Name: "Student Name", initials: "JC"
- 5-day streak
- 3 niche counts: Math (42), Science (56), English (26)

### Payment Cycles (3 cycles)

| ID | Period | Videos | Amount | Status | Proof |
|---|---|---|---|---|---|
| cycle-1 | Oct 1–15, 2023 | 15 | PKR 1,500 | Paid | `picsum.photos/seed/proof1` |
| cycle-2 | Oct 16–31, 2023 | 12 | PKR 1,200 | Processing | — |
| cycle-3 | Nov 1–15, 2023 | 8 | PKR 800 | Pending | — |

### Video History (33 entries)

- Spans Oct 6–25, 2023
- Mix of niches (tech, food, math, science, lifestyle, education)
- Mix of statuses (paid, pending)
- Each with mock TikTok link and title

### Chart Data

| Dataset | Values | Purpose |
|---|---|---|
| `uploadActivity` | 30 ints (0–3) | Heatmap — 30-day upload frequency |
| `earningsTrend` | 6 doubles (18K–31K) | Monthly earnings, Jun–Nov |
| `weeklyNiche` | 4 maps (math + science) | Weekly niche distribution |
| `dailyFrequency` | 7 doubles | Daily uploads, Mon–Sun |

---

## 14. Admin Design Prototypes

**Location:** `stitch_tiktok_automation_admin_dashboard (3)/stitch_tiktok_automation_admin_dashboard/`

These are **static HTML/Tailwind CSS mockups** of an admin-facing dashboard. They served as the visual design reference for the Flutter app.

### Screen Mappings

| HTML Prototype | Flutter Screen | Differences |
|---|---|---|
| `login_tiktok_student_portal/code.html` | `LoginScreen` | Nearly identical layout, same branding |
| `home_tiktok_student_portal/code.html` | `HomeScreen` | Admin has Urdu text, bento grid stats, FAB |
| `upload_tiktok_student_portal/code.html` | `UploadScreen` | 4-column niche grid, same 3-step flow |
| `my_videos_tiktok_student_portal/code.html` | `VideosScreen` | Additional status & month dropdowns |
| `payments_tiktok_student_portal/code.html` | `PaymentsScreen` | Niche performance section not in Flutter |
| `reports_tiktok_student_portal/code.html` | `ReportsScreen` | Donut chart + achievements section not in Flutter |

### Design System Document

The `academic_pulse/DESIGN.md` file (169 lines) contains the complete "Academic Pulse" design specification:

- **Color tokens:** 50+ Material 3-inspired color variables with surface, primary, secondary, tertiary, error, and fixed variant layers
- **Typography scale:** 7 named text styles from Headline-XL (32px) to Label-SM (12px)
- **Spacing system:** 4px unit, 8/16/24px vertical stacking, 16px page margins
- **Elevation:** 4 tonal levels (no shadows) using surface color variants
- **Component specs:** Buttons (48dp min height), Chips (pill-shaped), Cards (flat with borders), Inputs (underline-style)
- **Layout:** Fluid 4-column grid for 360dp–411dp viewports

---

## 15. Backend Integration Guide

To replace mock data with a real backend (e.g., Firebase, REST API):

### Step 1: Create Repository Layer

```dart
// lib/repositories/student_repository.dart
class StudentRepository {
  Future<StudentModel> fetchStudent(String id) async {
    // HTTP GET /api/students/{id}
    // Parse JSON → StudentModel
  }

  Future<List<VideoModel>> fetchVideos(String studentId) async {
    // HTTP GET /api/students/{id}/videos
  }

  Future<List<PaymentCycleModel>> fetchCycles(String studentId) async {
    // HTTP GET /api/students/{id}/cycles
  }

  Future<VideoModel> submitVideo(String studentId, String link, NicheType niche) async {
    // HTTP POST /api/students/{id}/videos
    // Body: { link, niche }
  }
}
```

### Step 2: Update AppProvider

Replace `MockData.student` and `MockData.videoHistory` with async repository calls:

```dart
class AppProvider extends ChangeNotifier {
  final repository = StudentRepository();

  Future<void> loadInitialData() async {
    _student = await repository.fetchStudent('user-1');
    _allVideos = await repository.fetchVideos('user-1');
    notifyListeners();
  }

  @override
  Future<void> submitUpload() async {
    _isLoading = true;
    notifyListeners();
    final newVideo = await repository.submitVideo(_student.id, _uploadLink, _selectedUploadNiche!);
    _allVideos = [newVideo, ..._allVideos];
    _isLoading = false;
    notifyListeners();
  }
}
```

### Step 3: Add Loading/Error States

Add `_isLoading`, `_errorMessage` fields to `AppProvider` and display loading spinners / error banners in screens.

### Step 4: Replace login with real auth

Use Firebase Auth or a custom JWT-based auth system instead of the simulated `login()`.

---

## 16. Developer Guidelines

### State Management
- Use `context.watch<AppProvider>()` for widgets that rebuild on state change
- Use `context.read<AppProvider>()` for one-time actions (button callbacks, `initState`)
- Always use `copyWith()` when updating models to preserve immutability

### Code Organization
- Keep feature logic inside its respective `features/<name>/` folder
- Shared widgets go in `widgets/` — never duplicate a component across features
- Color, text styles, and theme constants go in `core/`

### Naming Conventions
- Files: `snake_case.dart`
- Classes: `PascalCase`
- Variables/functions: `camelCase`
- Private members: `_prefixedWithUnderscore`

### Linting
- `flutter_lints` recommended rules enabled (`analysis_options.yaml`)
- Run `flutter analyze` before committing to catch issues

### Adding a New Screen
1. Create folder in `features/<name>/`
2. Create screen file
3. Add route in `app_router.dart` (inside the `ShellRoute` if it needs bottom nav, outside if standalone)
4. Add tab in `AppShell` if it needs bottom navigation
5. Add state to `AppProvider` if needed

---

## 17. Testing

### Current State
- `test/widget_test.dart` — contains a single stub test that references a counter (not updated for current UI)
- **No real tests exist yet** — this is a high-priority improvement area

### Recommended Test Structure

```
test/
├── widget_test.dart              # Updated smoke test
├── models/
│   └── app_models_test.dart      # Unit tests for models
├── providers/
│   └── app_provider_test.dart    # Unit tests for AppProvider
└── features/
    ├── login/
    │   └── login_screen_test.dart
    ├── home/
    │   └── home_screen_test.dart
    └── ...
```

### Running Tests

```bash
flutter test                       # All tests
flutter test test/widget_test.dart # Single file
flutter test --coverage            # With coverage
```

### Test Recommendations
1. **Smoke test** — Verify the app renders without errors
2. **Model tests** — Test `StudentModel` computed getters (totalVideos, paidVideos, etc.)
3. **Provider tests** — Test filtering logic, upload submission, auth state transitions
4. **Widget tests** — Test each screen renders key elements, test navigation flows
5. **Integration tests** — Test full upload flow from niche selection to success dialog

---

*Documentation generated for TikTok Automation Platform v1.0. Last updated: May 2026.*
