import 'dart:convert';
import 'package:crypto/crypto.dart';

/// Sync-related utility functions
class SyncUtils {
  SyncUtils._();

  /// Calculate hash of content for change detection
  static String calculateHash(String content) {
    return md5.convert(utf8.encode(content)).toString();
  }

  /// Check if content has changed by comparing hashes
  static bool hasChanged(String? oldHash, String newContent) {
    if (oldHash == null) return true;
    return oldHash != calculateHash(newContent);
  }

  /// Calculate backoff delay for retry mechanism
  /// Uses exponential backoff: 2s, 4s, 8s, 16s, etc.
  static Duration calculateBackoffDelay(int retryCount, {
    Duration initialDelay = const Duration(seconds: 2),
    int multiplier = 2,
    Duration maxDelay = const Duration(minutes: 5),
  }) {
    final delay = initialDelay * (multiplier * retryCount);
    return delay > maxDelay ? maxDelay : delay;
  }

  /// Determine sync priority based on note properties
  /// Returns 1-5, where 1 is highest priority
  static int calculateSyncPriority({
    required bool isPinned,
    required bool isFavorite,
    required DateTime updatedAt,
  }) {
    if (isPinned) return 1; // Highest priority
    if (isFavorite) return 2; // High priority

    final now = DateTime.now();
    final difference = now.difference(updatedAt);

    if (difference.inMinutes < 5) return 2; // Recent changes
    if (difference.inHours < 1) return 3; // Within an hour
    if (difference.inDays < 1) return 4; // Today
    return 5; // Lowest priority
  }

  /// Check if sync should be performed based on settings
  static bool shouldSync({
    required bool autoSyncEnabled,
    required bool syncOnlyWifi,
    required bool isConnected,
    required bool isWifi,
  }) {
    if (!autoSyncEnabled) return false;
    if (!isConnected) return false;
    if (syncOnlyWifi && !isWifi) return false;
    return true;
  }

  /// Format sync status message
  static String formatSyncStatus(String status, {int? pendingCount}) {
    switch (status.toLowerCase()) {
      case 'synced':
        return '✓ All notes synced';
      case 'syncing':
        return '🔄 Syncing...';
      case 'pending':
        final count = pendingCount ?? 0;
        return '⏳ $count ${count == 1 ? 'note' : 'notes'} pending';
      case 'error':
        return '❌ Sync failed';
      case 'offline':
        return '📡 Offline';
      default:
        return status;
    }
  }

  /// Get sync status icon
  static String getSyncStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'synced':
        return '✓';
      case 'syncing':
        return '🔄';
      case 'pending':
        return '⏳';
      case 'error':
        return '❌';
      case 'offline':
        return '📡';
      default:
        return '•';
    }
  }

  /// Check if retry should be attempted
  static bool shouldRetry(int retryCount, int maxRetries) {
    return retryCount < maxRetries;
  }

  /// Determine conflict resolution action
  /// Returns 'keep_local', 'keep_remote', or 'manual'
  static String determineConflictResolution({
    required DateTime localUpdatedAt,
    required DateTime remoteUpdatedAt,
    required String strategy,
  }) {
    if (strategy == 'manual') return 'manual';
    if (strategy == 'duplicate') return 'duplicate';

    // Last-write-wins strategy (default)
    if (localUpdatedAt.isAfter(remoteUpdatedAt)) {
      return 'keep_local';
    } else if (remoteUpdatedAt.isAfter(localUpdatedAt)) {
      return 'keep_remote';
    } else {
      // Same timestamp, prefer local
      return 'keep_local';
    }
  }

  /// Validate sync data integrity
  static bool validateSyncData(Map<String, dynamic> data) {
    if (!data.containsKey('id')) return false;
    if (!data.containsKey('title')) return false;
    if (!data.containsKey('content')) return false;
    if (!data.containsKey('updatedAt')) return false;
    return true;
  }

  /// Clean up old sync logs (older than 30 days)
  static bool shouldCleanupSyncLog(DateTime logDate) {
    final now = DateTime.now();
    final difference = now.difference(logDate);
    return difference.inDays > 30;
  }

  /// Calculate sync progress percentage
  static double calculateSyncProgress(int synced, int total) {
    if (total == 0) return 100.0;
    return (synced / total) * 100.0;
  }

  /// Format sync progress message
  static String formatSyncProgress(int synced, int total) {
    if (total == 0) return 'No notes to sync';
    if (synced == total) return 'All notes synced';
    return 'Synced $synced of $total notes';
  }

  /// Check if full sync is needed
  static bool needsFullSync(DateTime? lastFullSync, {
    Duration fullSyncInterval = const Duration(days: 7),
  }) {
    if (lastFullSync == null) return true;
    final now = DateTime.now();
    final difference = now.difference(lastFullSync);
    return difference > fullSyncInterval;
  }

  /// Generate sync batch key for grouping
  static String generateBatchKey(DateTime timestamp) {
    return '${timestamp.millisecondsSinceEpoch ~/ 1000}';
  }
}
