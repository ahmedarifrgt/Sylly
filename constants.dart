import 'package:flutter/material.dart';

// Color palette
const Color kPrimaryColor = Color(0xFF6366F1); // Indigo
const Color kPrimaryVariant = Color(0xFF4F46E5); // Darker Indigo
const Color kAccentColor = Color(0xFFF59E0B); // Amber
const Color kBackgroundColor = Color(0xFFF8FAFC); // Light Gray
const Color kSurfaceColor = Color(0xFFFFFFFF);
const Color kErrorColor = Color(0xFFEF4444); // Red
const Color kSuccessColor = Color(0xFF10B981); // Emerald
const Color kWarningColor = Color(0xFFF59E0B); // Amber

// Spacing & sizes
const double kPaddingSmall = 8.0;
const double kDefaultPadding = 16.0;
const double kPaddingLarge = 24.0;
const double kBorderRadius = 12.0;
const double kIconSize = 20.0;

// Common EdgeInsets
const EdgeInsets kPagePadding = EdgeInsets.all(kDefaultPadding);
const EdgeInsets kCardPadding = EdgeInsets.all(kPaddingSmall);

// Text styles (small, centralized helpers for quick usage)
const TextStyle kHeadingStyle =
    TextStyle(fontSize: 20, fontWeight: FontWeight.w600);
const TextStyle kSubtitleStyle = TextStyle(fontSize: 14, color: Colors.black54);

// Theme builder - call this from your `app.dart` / `main.dart`
ThemeData buildAppTheme({Brightness brightness = Brightness.light}) {
  final colorScheme =
      ColorScheme.fromSeed(seedColor: kPrimaryColor, brightness: brightness);
  // Build base theme from the color scheme to avoid depending on specific
  // TextTheme parameter names across Flutter versions. Then apply app-wide
  // customizations via copyWith.
  final base = ThemeData.from(
      colorScheme: colorScheme, textTheme: Typography.material2021().black);
  return base.copyWith(
    useMaterial3: true,
    scaffoldBackgroundColor: kBackgroundColor,
    appBarTheme: AppBarTheme(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      elevation: 1,
      centerTitle: true,
    ),
    cardTheme: CardTheme(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(kBorderRadius)),
      elevation: 2,
      color: kSurfaceColor,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
      contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}
