# TikTok Student Portal - Architecture & Workflow Documentation

## 1. Project Overview
The **TikTok Student Portal** is a Flutter-based mobile/web application designed for students participating in a TikTok automation program. It allows students to upload video links, track their earnings through payment cycles, monitor video performance, and manage their profile.

---

## 2. Technical Stack
- **Framework:** [Flutter](https://flutter.dev/)
- **State Management:** [Provider](https://pub.dev/packages/provider)
- **Theme & Styling:** Custom Design System (Vanilla CSS-like implementation in Dart)
- **Navigation:** Custom Router (`AppRouter`)
- **Icons:** Material Icons & Font Awesome (if applicable)
- **Fonts:** [Google Fonts (Poppins)](https://pub.dev/packages/google_fonts)

---

## 3. Project Structure
The project follows a **Feature-Based Clean Architecture** to ensure scalability and maintainability.

```text
lib/
├── core/               # Global configurations, themes, and providers
│   ├── app_colors.dart      # Centralized color palette
│   ├── app_text_styles.dart # Typography system
│   ├── app_theme.dart       # Main app theme configuration
│   ├── app_router.dart      # Navigation and route management
│   └── app_provider.dart    # Global state management logic
├── features/           # Independent modules of the app
│   ├── auth/                # Login and authentication flow
│   ├── home/                # Dashboard with stats overview
│   ├── videos/              # Video list and filtering system
│   ├── upload/              # Video link submission module
│   ├── payments/            # Detailed payment cycle history
│   └── reports/             # Performance and earnings reports
├── models/             # Data structure definitions (POJOs)
├── mock_data/          # Static data for testing and development
├── widgets/            # Reusable UI components (Shared Widgets)
└── main.dart           # Application entry point
```

---

## 4. Data Models
The application logic revolves around three core models located in `lib/models/app_models.dart`:

### `StudentModel`
Represents the user. Contains profile info and a list of `PaymentCycleModel`.
- **Fields:** `id`, `name`, `email`, `profileImage`, `earnings`, `paymentCycles`.

### `VideoModel`
Represents an individual video submission.
- **Fields:** `id`, `title`, `link`, `dateTime`, `niche`, `status`.
- **Niches:** Defined by `NicheType` enum (Tech, Food, Lifestyle, etc.).

### `PaymentCycleModel`
Represents a group of videos within a specific timeframe for payout.
- **Fields:** `id`, `startDate`, `endDate`, `videoCount`, `totalAmount`, `status` (Pending, Paid, Processing).

---

## 5. State Management (AppProvider)
The `AppProvider` (`lib/core/app_provider.dart`) is the brain of the application. It extends `ChangeNotifier` and handles:

- **Authentication:** `isLoggedIn` state and `login/logout` methods.
- **Filtering Logic:** 
    - `selectedNicheFilter`: Filters videos by category.
    - `selectedCycleId`: Filters videos by their assigned payment cycle.
    - `filteredVideos`: A getter that applies active filters to the raw video list.
- **Video Submission:** `submitUpload()` method handles adding new videos to the global list and updating the current payment cycle.
- **Data Grouping:** `videosByDate` getter organizes filtered videos into a Map for the UI list.

---

## 6. Core Workflows

### 1. Authentication Flow
- The app starts at `LoginScreen`.
- Upon successful login, `AppProvider` sets `isLoggedIn = true`.
- `AppRouter` reactively switches the root view to the main navigation shell.

### 2. Video Submission Workflow
1. User navigates to the **Upload** tab.
2. Selects a **Niche** and enters a **TikTok Link**.
3. Clicks **Submit**.
4. `AppProvider.submitUpload()`:
    - Creates a new `VideoModel`.
    - Updates the `currentCycle` (increments video count and estimated earnings).
    - Notifies listeners to refresh UI across all screens.

### 3. Payment Cycle Management
- Payments are handled in groups (Cycles).
- The **Payments Screen** shows a summary of all cycles.
- Clicking a cycle updates the `selectedCycleId` in the provider, redirecting the user to the **Videos Screen** to see only videos belonging to that specific cycle.

### 4. Video Filtering
- Users can filter videos by Niche (Tabs at the top) or by Cycle (Dropdown).
- The `filteredVideos` getter in the provider ensures that the UI stays in sync whenever a filter is changed.

---

## 7. Design System
- **Colors:** Defined in `AppColors`. Uses a premium palette with primary brand colors and status colors (Success, Warning, Info).
- **Typography:** Uses `GoogleFonts.poppins`. Headings, body text, and captions are standardized in `AppTextStyles`.
- **Components:** Reusable elements like `AppTopBar` and `SharedWidgets` ensure visual consistency.

---

## 8. Guidelines for Future AI / Developers
When making improvements, follow these rules:

1. **State Immutability:** When updating models in `AppProvider`, use the `copyWith` pattern (if available) or create new list instances to ensure Flutter detects the changes.
2. **Feature Isolation:** Keep logic related to a place specific feature inside its respective folder in `features/`.
3. **Provider Usage:** Always use `context.watch<AppProvider>()` for UI updates and `context.read<AppProvider>()` for one-time actions (like button clicks).
4. **Mock to Real Data:** To transition to a backend (e.g., Firebase), update `AppProvider` to fetch data from a repository instead of `MockData`.
5. **No Redundancy:** Avoid adding per-video payment status if the project is moving towards aggregate cycle-based metrics.

---
*Documentation generated for TikTok Student Portal v1.0*
