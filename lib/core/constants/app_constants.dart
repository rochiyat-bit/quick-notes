/// Application-wide constants
class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Quick Note';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Capture ideas instantly';

  // Database
  static const String hiveBoxNotes = 'notes_box';
  static const String hiveBoxCategories = 'categories_box';
  static const String hiveBoxSettings = 'settings_box';
  static const String hiveBoxUser = 'user_box';
  static const String hiveBoxSyncQueue = 'sync_queue_box';
  static const String hiveBoxSyncStatus = 'sync_status_box';

  // Google Drive
  static const String googleDriveAppDataFolder = 'appDataFolder';
  static const String googleDriveNotesFolderName = 'QuickNoteData';
  static const String googleDriveMimeTypeJson = 'application/json';

  // Google OAuth Scopes
  static const List<String> googleScopes = [
    'https://www.googleapis.com/auth/drive.appdata',
    'https://www.googleapis.com/auth/drive.file',
  ];

  // Sync Settings
  static const int syncRetryMaxAttempts = 3;
  static const int syncBatchSize = 10;
  static const Duration syncDebounceDelay = Duration(seconds: 2);
  static const Duration syncBackoffInitialDelay = Duration(seconds: 2);
  static const int syncBackoffMultiplier = 2;
  static const int syncIntervalMinutes = 15;

  // Search & Filter
  static const int searchDebounceMilliseconds = 300;
  static const int recentSearchesMaxCount = 10;

  // Auto-save
  static const Duration autoSaveDebounceDelay = Duration(seconds: 1);

  // Trash retention
  static const int trashRetentionDays = 30;

  // UI
  static const int notePreviewMaxLines = 3;
  static const int notePreviewMaxLength = 150;
  static const double defaultPadding = 16.0;
  static const double defaultMargin = 16.0;
  static const double defaultBorderRadius = 12.0;
  static const double cardElevation = 2.0;

  // Animation
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration fastAnimationDuration = Duration(milliseconds: 200);
  static const Duration slowAnimationDuration = Duration(milliseconds: 500);

  // Voice Input
  static const int voiceRecordingMaxDurationSeconds = 300; // 5 minutes
  static const String defaultVoiceLanguage = 'en_US';

  // Supported voice languages
  static const Map<String, String> supportedVoiceLanguages = {
    'en_US': 'English (US)',
    'en_GB': 'English (UK)',
    'id_ID': 'Indonesian',
    'es_ES': 'Spanish',
    'fr_FR': 'French',
    'de_DE': 'German',
    'ja_JP': 'Japanese',
    'ko_KR': 'Korean',
    'zh_CN': 'Chinese (Simplified)',
  };

  // Default Categories
  static const List<Map<String, dynamic>> defaultCategories = [
    {
      'name': 'Personal',
      'icon': 'person',
      'colorCode': '#4CAF50',
      'order': 1,
    },
    {
      'name': 'Work',
      'icon': 'work',
      'colorCode': '#2196F3',
      'order': 2,
    },
    {
      'name': 'Ideas',
      'icon': 'lightbulb',
      'colorCode': '#FFC107',
      'order': 3,
    },
    {
      'name': 'Shopping',
      'icon': 'shopping_cart',
      'colorCode': '#FF9800',
      'order': 4,
    },
    {
      'name': 'Todo',
      'icon': 'check_circle',
      'colorCode': '#9C27B0',
      'order': 5,
    },
  ];

  // Note Colors
  static const List<Map<String, String>> noteColors = [
    {'name': 'Red', 'code': '#EF5350'},
    {'name': 'Pink', 'code': '#EC407A'},
    {'name': 'Purple', 'code': '#AB47BC'},
    {'name': 'Blue', 'code': '#42A5F5'},
    {'name': 'Cyan', 'code': '#26C6DA'},
    {'name': 'Green', 'code': '#66BB6A'},
    {'name': 'Yellow', 'code': '#FFEE58'},
    {'name': 'Orange', 'code': '#FFA726'},
    {'name': 'Grey', 'code': '#BDBDBD'},
  ];

  // Error Messages
  static const String errorNetworkUnavailable = 'No internet connection';
  static const String errorAuthFailed = 'Authentication failed';
  static const String errorSyncFailed = 'Sync failed. Will retry later.';
  static const String errorVoicePermissionDenied = 'Microphone permission denied';
  static const String errorVoiceNotAvailable = 'Voice recognition not available';
  static const String errorGeneric = 'Something went wrong. Please try again.';

  // Success Messages
  static const String successNoteSaved = 'Note saved';
  static const String successNoteDeleted = 'Note deleted';
  static const String successSyncComplete = 'Sync completed successfully';
  static const String successSignedIn = 'Signed in successfully';
  static const String successSignedOut = 'Signed out successfully';

  // Shared Preferences Keys
  static const String prefKeyThemeMode = 'theme_mode';
  static const String prefKeyAutoSync = 'auto_sync';
  static const String prefKeySyncOnlyWifi = 'sync_only_wifi';
  static const String prefKeyDefaultCategory = 'default_category';
  static const String prefKeyVoiceLanguage = 'voice_language';
  static const String prefKeySortBy = 'sort_by';
  static const String prefKeySortOrder = 'sort_order';
}
