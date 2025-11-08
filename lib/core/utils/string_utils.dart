import 'dart:convert';
import 'package:crypto/crypto.dart';

/// String utility functions
class StringUtils {
  StringUtils._();

  /// Truncate string to max length with ellipsis
  static String truncate(String text, int maxLength, {String ellipsis = '...'}) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}$ellipsis';
  }

  /// Capitalize first letter
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  /// Capitalize first letter of each word
  static String capitalizeWords(String text) {
    if (text.isEmpty) return text;
    return text.split(' ').map((word) => capitalize(word)).join(' ');
  }

  /// Check if string is empty or whitespace only
  static bool isBlank(String? text) {
    return text == null || text.trim().isEmpty;
  }

  /// Check if string is not empty and not whitespace only
  static bool isNotBlank(String? text) {
    return !isBlank(text);
  }

  /// Remove extra whitespace
  static String normalizeWhitespace(String text) {
    return text.trim().replaceAll(RegExp(r'\s+'), ' ');
  }

  /// Extract preview from content
  static String extractPreview(String content, {int maxLength = 150}) {
    final normalized = normalizeWhitespace(content);
    return truncate(normalized, maxLength);
  }

  /// Generate note title from content (first line or first 50 chars)
  static String generateTitleFromContent(String content) {
    if (isBlank(content)) return 'Untitled Note';

    final normalized = normalizeWhitespace(content);
    final firstLine = normalized.split('\n').first;

    if (firstLine.length <= 50) {
      return firstLine;
    } else {
      return truncate(firstLine, 50);
    }
  }

  /// Count words in text
  static int countWords(String text) {
    if (isBlank(text)) return 0;
    return text.trim().split(RegExp(r'\s+')).length;
  }

  /// Estimate reading time in minutes
  static int estimateReadingTime(String text) {
    final wordCount = countWords(text);
    const averageWordsPerMinute = 200;
    final minutes = (wordCount / averageWordsPerMinute).ceil();
    return minutes > 0 ? minutes : 1;
  }

  /// Generate MD5 hash of string (for change detection)
  static String generateMD5(String text) {
    return md5.convert(utf8.encode(text)).toString();
  }

  /// Highlight search query in text
  static String highlightSearchQuery(String text, String query) {
    if (isBlank(query)) return text;
    final regex = RegExp(query, caseSensitive: false);
    return text.replaceAllMapped(regex, (match) => '**${match.group(0)}**');
  }

  /// Remove markdown formatting
  static String removeMarkdown(String text) {
    return text
        .replaceAll(RegExp(r'\*\*(.+?)\*\*'), r'$1') // Bold
        .replaceAll(RegExp(r'\*(.+?)\*'), r'$1') // Italic
        .replaceAll(RegExp(r'\_(.+?)\_'), r'$1') // Italic underscore
        .replaceAll(RegExp(r'\#+ '), '') // Headers
        .replaceAll(RegExp(r'\[(.+?)\]\(.+?\)'), r'$1'); // Links
  }

  /// Sanitize filename (remove invalid characters)
  static String sanitizeFilename(String filename) {
    return filename.replaceAll(RegExp(r'[<>:"/\\|?*]'), '_');
  }

  /// Generate unique ID from timestamp
  static String generateTimestampId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }

  /// Check if string contains only digits
  static bool isNumeric(String? text) {
    if (text == null) return false;
    return RegExp(r'^\d+$').hasMatch(text);
  }

  /// Check if string is valid email
  static bool isEmail(String? text) {
    if (text == null) return false;
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(text);
  }

  /// Check if string is valid URL
  static bool isUrl(String? text) {
    if (text == null) return false;
    return RegExp(
      r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$',
    ).hasMatch(text);
  }

  /// Parse hashtags from text
  static List<String> extractHashtags(String text) {
    final regex = RegExp(r'#(\w+)');
    final matches = regex.allMatches(text);
    return matches.map((match) => match.group(1)!).toList();
  }

  /// Replace hashtags with clickable links (for display)
  static String formatHashtags(String text) {
    return text.replaceAllMapped(
      RegExp(r'#(\w+)'),
      (match) => '[#${match.group(1)}]',
    );
  }

  /// Compare two strings case-insensitively
  static bool equalsIgnoreCase(String? a, String? b) {
    if (a == null && b == null) return true;
    if (a == null || b == null) return false;
    return a.toLowerCase() == b.toLowerCase();
  }

  /// Search for query in text (case-insensitive)
  static bool containsIgnoreCase(String text, String query) {
    return text.toLowerCase().contains(query.toLowerCase());
  }

  /// Get file extension from filename
  static String? getFileExtension(String filename) {
    final parts = filename.split('.');
    return parts.length > 1 ? parts.last : null;
  }

  /// Remove file extension from filename
  static String removeFileExtension(String filename) {
    final parts = filename.split('.');
    if (parts.length > 1) {
      parts.removeLast();
    }
    return parts.join('.');
  }
}
