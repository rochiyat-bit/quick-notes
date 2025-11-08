import 'package:flutter/material.dart';

/// Application color palette
class AppColors {
  AppColors._();

  // Primary Colors
  static const Color primary = Color(0xFF2196F3); // Blue
  static const Color primaryDark = Color(0xFF1976D2);
  static const Color primaryLight = Color(0xFF64B5F6);

  // Secondary Colors
  static const Color secondary = Color(0xFFFFC107); // Amber
  static const Color secondaryDark = Color(0xFFFFA000);
  static const Color secondaryLight = Color(0xFFFFD54F);

  // Semantic Colors
  static const Color success = Color(0xFF4CAF50); // Green
  static const Color error = Color(0xFFF44336); // Red
  static const Color warning = Color(0xFFFF9800); // Orange
  static const Color info = Color(0xFF2196F3); // Blue

  // Note Colors
  static const Color noteRed = Color(0xFFEF5350);
  static const Color notePink = Color(0xFFEC407A);
  static const Color notePurple = Color(0xFFAB47BC);
  static const Color noteBlue = Color(0xFF42A5F5);
  static const Color noteCyan = Color(0xFF26C6DA);
  static const Color noteGreen = Color(0xFF66BB6A);
  static const Color noteYellow = Color(0xFFFFEE58);
  static const Color noteOrange = Color(0xFFFFA726);
  static const Color noteGrey = Color(0xFFBDBDBD);

  // Background Colors - Light Theme
  static const Color backgroundLight = Color(0xFFF5F5F5);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color cardLight = Color(0xFFFFFFFF);

  // Background Colors - Dark Theme
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color cardDark = Color(0xFF2C2C2C);

  // Text Colors - Light Theme
  static const Color textPrimaryLight = Color(0xFF212121);
  static const Color textSecondaryLight = Color(0xFF757575);
  static const Color textHintLight = Color(0xFFBDBDBD);

  // Text Colors - Dark Theme
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFB0B0B0);
  static const Color textHintDark = Color(0xFF6B6B6B);

  // Divider & Border
  static const Color dividerLight = Color(0xFFE0E0E0);
  static const Color dividerDark = Color(0xFF424242);

  // Icon Colors
  static const Color iconLight = Color(0xFF757575);
  static const Color iconDark = Color(0xFFB0B0B0);

  // Sync Status Colors
  static const Color syncedColor = success;
  static const Color syncingColor = primary;
  static const Color syncErrorColor = error;
  static const Color syncPendingColor = warning;
  static const Color offlineColor = Color(0xFF9E9E9E);

  // Shadow
  static const Color shadowLight = Color(0x1A000000);
  static const Color shadowDark = Color(0x40000000);

  /// Get note color by hex code
  static Color getNoteColor(String hexCode) {
    final hex = hexCode.replaceAll('#', '');
    return Color(int.parse('0xFF$hex'));
  }

  /// Get list of all note colors
  static List<Color> getAllNoteColors() {
    return [
      noteRed,
      notePink,
      notePurple,
      noteBlue,
      noteCyan,
      noteGreen,
      noteYellow,
      noteOrange,
      noteGrey,
    ];
  }

  /// Get sync status color
  static Color getSyncStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'synced':
        return syncedColor;
      case 'syncing':
        return syncingColor;
      case 'error':
      case 'failed':
        return syncErrorColor;
      case 'pending':
        return syncPendingColor;
      case 'offline':
        return offlineColor;
      default:
        return iconLight;
    }
  }
}
