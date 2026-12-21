import 'dart:async';

import 'package:flutter/material.dart';

import 'finance/finance_cloud.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const WishlistApp());
  unawaited(FinanceCloud.instance.start());
}

class WishlistApp extends StatelessWidget {
  const WishlistApp({super.key});

  @override
  Widget build(BuildContext context) {
    const paper = Color(0xFFF8F4EE);
    const ink = Color(0xFF292026);
    const accent = Color(0xFF8D3B4C);
    const line = Color(0xFFE9DED6);
    final colors = ColorScheme.fromSeed(seedColor: accent).copyWith(
      primary: accent,
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFFF8E2DF),
      onPrimaryContainer: const Color(0xFF702D3C),
      surface: paper,
      onSurface: ink,
      onSurfaceVariant: const Color(0xFF6D5E62),
      surfaceContainerLowest: const Color(0xFFFFFCF9),
      surfaceContainerLow: const Color(0xFFF5EEE8),
      surfaceContainerHighest: const Color(0xFFEDE3DC),
      outline: const Color(0xFF867479),
      outlineVariant: line,
    );

    return MaterialApp(
      title: 'Stash',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colors,
        scaffoldBackgroundColor: paper,
        dividerColor: line,
        bottomSheetTheme: BottomSheetThemeData(
          backgroundColor: paper,
          surfaceTintColor: Colors.transparent,
          dragHandleColor: colors.outline,
          constraints: const BoxConstraints(maxWidth: 620),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
        ),
        dialogTheme: DialogThemeData(
          backgroundColor: colors.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size(0, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            textStyle: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
        popupMenuTheme: PopupMenuThemeData(
          color: colors.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        snackBarTheme: const SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
