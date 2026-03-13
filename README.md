# Slyce

A cross-platform food delivery app built with Flutter — featuring a **customer mobile app** and a **restaurant partner web dashboard** from a single codebase.

---

## Overview

Slyce connects health-conscious customers with restaurants that care. The platform ships as two experiences:

- **Mobile app** — customer-facing app for browsing restaurants, ordering meals, and tracking nutrition goals
- **Web dashboard** — restaurant partner portal for managing menus, monitoring live orders, and viewing revenue analytics

Both are built from the same Flutter project and automatically route based on platform at startup.

---

## Features

### Mobile App (Customer)
- Personalized onboarding — collects gender, weight, height, activity level, allergies, and food preferences
- Home feed with restaurant listings and recommended meals by category
- Full restaurant menus with nutrition info (calories, protein, carbs, fats) per item
- Portion selection, extras, and add-to-cart flow
- Cart with order summary and checkout
- Subscription plans screen
- Profile page with weight history tracking
- Order tracking screen
- Address management

### Web Dashboard (Restaurant Partner)
- Marketing landing page with feature highlights and stats
- Secure login with email/password or Google
- Overview dashboard — summary cards (orders, revenue, customers, cancellations), monthly revenue bar chart, live order monitor, and recent orders table
- Full order history with filterable status tabs (All / Pending / Preparing / On the way / Delivered / Cancelled)
- Menu management — browse existing items, view meal details with nutrition chips and ingredients, add new meals with ingredient builder, nutrition inputs, and image upload

---

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter SDK ^3.10.1 |
| State management | Provider ^6.1.2 |
| Charts | fl_chart ^0.69.0 |
| Maps | flutter_map ^7.0.2 + latlong2 ^0.9.1 |
| Fonts | Google Fonts — Inter |
| HTTP | http ^1.2.2 |

---

## Project Structure

```
lib/
├── main.dart                    # Entry point — routes web vs mobile via kIsWeb
├── app_theme.dart               # Global color constants & MaterialApp theme
├── config/
│   └── app_config.dart          # API base URL and key configuration
├── models/
│   ├── menu_item.dart           # MenuItem, NutritionInfo, Ingredient, ExtraItem
│   ├── restaurant.dart          # Restaurant, OpeningHours
│   └── cart_item.dart           # CartItem
├── data/
│   └── mock_data.dart           # Mock restaurants, menus, categories
├── providers/
│   └── cart_provider.dart       # CartProvider (ChangeNotifier)
├── screens/
│   ├── auth/
│   │   ├── sign_in_screen.dart
│   │   └── sign_up_screen.dart
│   ├── onboarding/
│   │   ├── gender_screen.dart
│   │   ├── weight_screen.dart
│   │   ├── height_screen.dart
│   │   ├── activity_screen.dart
│   │   ├── allergies_screen.dart
│   │   ├── food_preferences_screen.dart
│   │   └── plan_screen.dart
│   ├── home/
│   │   └── home_screen.dart
│   ├── restaurant/
│   │   ├── restaurant_menu_screen.dart
│   │   └── restaurant_info_screen.dart
│   ├── item/
│   │   └── item_detail_screen.dart
│   ├── cart/
│   │   └── cart_screen.dart
│   ├── subscribe/
│   │   └── subscribe_screen.dart
│   ├── profile/
│   │   ├── profile_screen.dart
│   │   ├── addresses_screen.dart
│   │   └── weight_history_screen.dart
│   ├── order/
│   │   └── order_tracking_screen.dart
│   ├── main_scaffold.dart       # Bottom nav (Home / Subscribe / Cart / Profile)
│   └── web/                     # Restaurant web dashboard
│       ├── web_landing_screen.dart
│       ├── web_login_screen.dart
│       ├── web_dashboard_shell.dart   # Sidebar + top bar layout
│       └── pages/
│           ├── overview_page.dart     # Stats, chart, live monitor, recent orders
│           ├── orders_page.dart       # Order history with filters
│           └── menu_page.dart         # Menu list, meal detail, new meal form
└── widgets/
    ├── primary_button.dart
    ├── custom_text_field.dart
    ├── onboarding_scaffold.dart
    └── ruler_picker.dart
```

---

## Navigation / Routes

```
Mobile:  /sign-in → /sign-up → /gender → /weight → /height
                  → /activity → /allergies → /food-preferences → /plan → /home

Web:     /web-landing → /web-login → /web-dashboard
```

The platform is detected automatically:

```dart
initialRoute: kIsWeb ? '/web-landing' : '/sign-in',
```

---

## How to Run

### 1. Prerequisites

Make sure you have the following installed:

| Tool | Version | Download |
|---|---|---|
| Flutter | ^3.10.1 | https://flutter.dev/docs/get-started/install |
| Dart | Included with Flutter | — |
| Android Studio | Latest | https://developer.android.com/studio |
| VS Code (optional) | Latest | https://code.visualstudio.com |
| Chrome | Any | For web |

Verify your setup:
```bash
flutter doctor
```
All checkmarks should be green before proceeding.

---

### 2. Clone the Repository

```bash
git clone https://github.com/Youssefosama000/SLYCE.git
cd SLYCE
```

---

### 3. Install Dependencies

```bash
flutter pub get
```

---

### 4. Run the Mobile App (Android / iOS)

**Android:**

Connect an Android phone via USB (enable Developer Mode + USB Debugging), or start an Android emulator from Android Studio.

```bash
flutter run
```

The app will launch and show the Sign In screen.

**iOS (Mac only):**

```bash
flutter run -d ios
```

> iOS requires a Mac with Xcode installed and an Apple Developer account.

---

### 5. Run the Web Dashboard

```bash
flutter run -d chrome
```

This opens the restaurant partner portal in Chrome, starting at the landing page.

---

### 6. Build for Distribution

**Android APK (recommended for sharing with team):**

```bash
flutter build apk --split-per-abi --release
```

This generates 3 APKs in `build/app/outputs/flutter-apk/`:

| File | Use for |
|---|---|
| `app-arm64-v8a-release.apk` | Modern phones (2017+) — use this first |
| `app-armeabi-v7a-release.apk` | Older Android phones |
| `app-x86_64-release.apk` | Emulators |

To install: send the APK file to your phone, enable **Install from unknown sources** in Settings, then open the file.

**Web (static build):**

```bash
flutter build web --release
```

Output is in `build/web/` — deploy to any static hosting (Netlify, Vercel, Firebase Hosting, etc.).

---

## Color Palette

| Token | Hex | Usage |
|---|---|---|
| `kBgColor` | `#F5EDE0` | App background (warm beige) |
| `kPrimaryGreen` | `#4A7C59` | Primary buttons, accents |
| `kDarkGreen` | `#2E5B3F` | Hover / pressed states |
| `kDarkColor` | `#1C1C1C` | Primary text |
| `kGreyColor` | `#9E9E9E` | Secondary / muted text |
| `kLightGrey` | `#D8D0C4` | Dividers, borders |
| `kCardColor` | `#EDE5D5` | Card fills, input backgrounds |
| `kWhite` | `#FFFFFF` | Surfaces |

---

## Configuration

Before connecting to a real backend, update the API config in `lib/main.dart`:

```dart
AppConfig.init(
  apiKey: 'YOUR_API_KEY',
  baseUrl: 'https://api.slyce.app/v1',
);
```

---

## License

This project is private and proprietary. All rights reserved.
