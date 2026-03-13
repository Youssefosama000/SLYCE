import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app_theme.dart';
import 'config/app_config.dart';
import 'providers/cart_provider.dart';
import 'screens/auth/sign_in_screen.dart';
import 'screens/auth/sign_up_screen.dart';
import 'screens/onboarding/gender_screen.dart';
import 'screens/onboarding/weight_screen.dart';
import 'screens/onboarding/height_screen.dart';
import 'screens/onboarding/activity_screen.dart';
import 'screens/onboarding/allergies_screen.dart';
import 'screens/onboarding/food_preferences_screen.dart';
import 'screens/onboarding/plan_screen.dart';
import 'screens/main_scaffold.dart';
import 'screens/web/web_landing_screen.dart';
import 'screens/web/web_login_screen.dart';
import 'screens/web/web_dashboard_shell.dart';

void main() {
  // TODO: replace with the API key from your backend
  AppConfig.init(
    apiKey: '',
    baseUrl: 'https://api.slyce.app/v1',
  );
  runApp(const SlyceApp());
}

class SlyceApp extends StatelessWidget {
  const SlyceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: MaterialApp(
        title: 'Slyce',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        initialRoute: kIsWeb ? '/web-landing' : '/sign-in',
        routes: {
          // ── Web (restaurant dashboard) ──────────────────────────
          '/web-landing': (_) => const WebLandingScreen(),
          '/web-login': (_) => const WebLoginScreen(),
          '/web-dashboard': (_) => const WebDashboardShell(),

          // ── Mobile (customer app) ───────────────────────────────
          '/sign-in': (_) => const SignInScreen(),
          '/sign-up': (_) => const SignUpScreen(),
          '/gender': (_) => const GenderScreen(),
          '/weight': (_) => const WeightScreen(),
          '/height': (_) => const HeightScreen(),
          '/activity': (_) => const ActivityScreen(),
          '/allergies': (_) => const AllergiesScreen(),
          '/food-preferences': (_) => const FoodPreferencesScreen(),
          '/plan': (_) => const PlanScreen(),
          '/home': (_) => const MainScaffold(),
        },
      ),
    );
  }
}
