import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'screens/statistics_screen.dart';
import 'screens/add_expense_screen.dart';
import 'screens/wallet_screen.dart';
import 'screens/ai_insights_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/expense_breakdown_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const SmartSpendApp());
}

class SmartSpendApp extends StatelessWidget {
  const SmartSpendApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartSpend',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/splash',
      routes: {
        '/splash':      (_) => const SplashScreen(),
        '/login':       (_) => const LoginScreen(),
        '/signup':      (_) => const SignupScreen(),
        '/home':        (_) => const HomeScreen(),
        '/statistics':  (_) => const StatisticsScreen(),
        '/add-expense': (_) => const AddExpenseScreen(),
        '/wallet':      (_) => const WalletScreen(),
        '/ai-insights': (_) => const AiInsightsScreen(),
        '/profile':     (_) => const ProfileScreen(),
        '/breakdown':   (_) => const ExpenseBreakdownScreen(),
      },
    );
  }
}

class AppTheme {
  static const Color primary      = Color(0xFF2D9E8F);
  static const Color primaryDark  = Color(0xFF1E7A6D);
  static const Color primaryLight = Color(0xFF4EC9B8);
  static const Color accent       = Color(0xFF26A69A);
  static const Color background   = Color(0xFFF5F7F9);
  static const Color surface      = Color(0xFFFFFFFF);
  static const Color textDark     = Color(0xFF1A1A2E);
  static const Color textMedium   = Color(0xFF6B7280);
  static const Color textLight    = Color(0xFFB0B7C3);
  static const Color income       = Color(0xFF4CAF50);
  static const Color expense      = Color(0xFFE74C3C);
  static const Color warning      = Color(0xFFF59E0B);
  static const Color cardBg       = Color(0xFFF0FAF9);

  static ThemeData get lightTheme {
    final base = GoogleFonts.poppinsTextTheme();
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: primary,
        secondary: accent,
        surface: surface,
      ),
      scaffoldBackgroundColor: background,
      textTheme: base,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
          minimumSize: const Size(double.infinity, 52),
          textStyle: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primary, width: 1.5),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}
