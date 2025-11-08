import 'package:flutter_test/flutter_test.dart';
import 'package:quick_note/core/utils/string_utils.dart';

void main() {
  group('StringUtils', () {
    group('truncate', () {
      test('should truncate string longer than max length', () {
        const text = 'This is a very long text that needs truncation';
        final result = StringUtils.truncate(text, 20);

        expect(result, 'This is a very long ...');
        expect(result.length, 23); // 20 + 3 (ellipsis)
      });

      test('should return original string if shorter than max length', () {
        const text = 'Short text';
        final result = StringUtils.truncate(text, 20);

        expect(result, text);
      });

      test('should handle custom ellipsis', () {
        const text = 'This is a long text';
        final result = StringUtils.truncate(text, 10, ellipsis: '---');

        expect(result, 'This is a ---');
      });
    });

    group('capitalize', () {
      test('should capitalize first letter', () {
        const text = 'hello world';
        final result = StringUtils.capitalize(text);

        expect(result, 'Hello world');
      });

      test('should handle already capitalized text', () {
        const text = 'Hello World';
        final result = StringUtils.capitalize(text);

        expect(result, 'Hello World');
      });

      test('should handle empty string', () {
        const text = '';
        final result = StringUtils.capitalize(text);

        expect(result, '');
      });

      test('should handle single character', () {
        const text = 'a';
        final result = StringUtils.capitalize(text);

        expect(result, 'A');
      });
    });

    group('capitalizeWords', () {
      test('should capitalize first letter of each word', () {
        const text = 'hello world from flutter';
        final result = StringUtils.capitalizeWords(text);

        expect(result, 'Hello World From Flutter');
      });

      test('should handle already capitalized words', () {
        const text = 'Hello World';
        final result = StringUtils.capitalizeWords(text);

        expect(result, 'Hello World');
      });
    });

    group('isBlank', () {
      test('should return true for null', () {
        expect(StringUtils.isBlank(null), true);
      });

      test('should return true for empty string', () {
        expect(StringUtils.isBlank(''), true);
      });

      test('should return true for whitespace only', () {
        expect(StringUtils.isBlank('   '), true);
        expect(StringUtils.isBlank('\t\n'), true);
      });

      test('should return false for non-empty string', () {
        expect(StringUtils.isBlank('hello'), false);
        expect(StringUtils.isBlank('  hello  '), false);
      });
    });

    group('isNotBlank', () {
      test('should return false for null', () {
        expect(StringUtils.isNotBlank(null), false);
      });

      test('should return false for empty string', () {
        expect(StringUtils.isNotBlank(''), false);
      });

      test('should return true for non-empty string', () {
        expect(StringUtils.isNotBlank('hello'), true);
      });
    });

    group('normalizeWhitespace', () {
      test('should remove leading and trailing whitespace', () {
        const text = '  hello world  ';
        final result = StringUtils.normalizeWhitespace(text);

        expect(result, 'hello world');
      });

      test('should replace multiple spaces with single space', () {
        const text = 'hello    world';
        final result = StringUtils.normalizeWhitespace(text);

        expect(result, 'hello world');
      });

      test('should handle tabs and newlines', () {
        const text = 'hello\t\nworld';
        final result = StringUtils.normalizeWhitespace(text);

        expect(result, 'hello world');
      });
    });

    group('countWords', () {
      test('should count words correctly', () {
        expect(StringUtils.countWords('hello world'), 2);
        expect(StringUtils.countWords('one two three four'), 4);
      });

      test('should handle extra whitespace', () {
        expect(StringUtils.countWords('  hello   world  '), 2);
      });

      test('should return 0 for empty string', () {
        expect(StringUtils.countWords(''), 0);
        expect(StringUtils.countWords('   '), 0);
      });

      test('should return 0 for null', () {
        expect(StringUtils.countWords(null), 0);
      });
    });

    group('estimateReadingTime', () {
      test('should estimate reading time correctly', () {
        // ~200 words per minute
        final text = List.generate(400, (i) => 'word').join(' ');
        final minutes = StringUtils.estimateReadingTime(text);

        expect(minutes, 2);
      });

      test('should return at least 1 minute for small text', () {
        expect(StringUtils.estimateReadingTime('hello'), 1);
      });

      test('should handle empty text', () {
        expect(StringUtils.estimateReadingTime(''), 1);
      });
    });

    group('generateMD5', () {
      test('should generate consistent MD5 hash', () {
        const text = 'hello world';
        final hash1 = StringUtils.generateMD5(text);
        final hash2 = StringUtils.generateMD5(text);

        expect(hash1, hash2);
        expect(hash1.length, 32); // MD5 is always 32 characters
      });

      test('should generate different hashes for different strings', () {
        final hash1 = StringUtils.generateMD5('hello');
        final hash2 = StringUtils.generateMD5('world');

        expect(hash1, isNot(hash2));
      });

      test('should handle empty string', () {
        final hash = StringUtils.generateMD5('');

        expect(hash.length, 32);
      });
    });

    group('containsIgnoreCase', () {
      test('should find match ignoring case', () {
        expect(StringUtils.containsIgnoreCase('Hello World', 'hello'), true);
        expect(StringUtils.containsIgnoreCase('Hello World', 'WORLD'), true);
        expect(StringUtils.containsIgnoreCase('Hello World', 'WoRlD'), true);
      });

      test('should return false for non-match', () {
        expect(StringUtils.containsIgnoreCase('Hello World', 'flutter'), false);
      });
    });

    group('isEmail', () {
      test('should validate correct email addresses', () {
        expect(StringUtils.isEmail('test@example.com'), true);
        expect(StringUtils.isEmail('user.name@domain.co.uk'), true);
        expect(StringUtils.isEmail('user+tag@example.com'), true);
      });

      test('should reject invalid email addresses', () {
        expect(StringUtils.isEmail('invalid.email'), false);
        expect(StringUtils.isEmail('@example.com'), false);
        expect(StringUtils.isEmail('test@'), false);
        expect(StringUtils.isEmail(''), false);
        expect(StringUtils.isEmail(null), false);
      });
    });

    group('isUrl', () {
      test('should validate correct URLs', () {
        expect(StringUtils.isUrl('https://example.com'), true);
        expect(StringUtils.isUrl('http://www.example.com'), true);
        expect(StringUtils.isUrl('https://example.com/path?query=value'), true);
      });

      test('should reject invalid URLs', () {
        expect(StringUtils.isUrl('not a url'), false);
        expect(StringUtils.isUrl('example.com'), false);
        expect(StringUtils.isUrl(''), false);
        expect(StringUtils.isUrl(null), false);
      });
    });

    group('extractHashtags', () {
      test('should extract hashtags from text', () {
        const text = 'This is #flutter and #dart code';
        final tags = StringUtils.extractHashtags(text);

        expect(tags, ['flutter', 'dart']);
      });

      test('should handle multiple hashtags', () {
        const text = '#mobile #development #flutter #dart';
        final tags = StringUtils.extractHashtags(text);

        expect(tags, ['mobile', 'development', 'flutter', 'dart']);
      });

      test('should return empty list if no hashtags', () {
        const text = 'No hashtags here';
        final tags = StringUtils.extractHashtags(text);

        expect(tags, isEmpty);
      });
    });

    group('generateTitleFromContent', () {
      test('should use first line as title if short', () {
        const content = 'Short title\nRest of the content';
        final title = StringUtils.generateTitleFromContent(content);

        expect(title, 'Short title');
      });

      test('should truncate long first line', () {
        const content =
            'This is a very long first line that exceeds the maximum title length\nRest of content';
        final title = StringUtils.generateTitleFromContent(content);

        expect(title.length, 53); // 50 + "..."
        expect(title.endsWith('...'), true);
      });

      test('should handle empty content', () {
        const content = '';
        final title = StringUtils.generateTitleFromContent(content);

        expect(title, 'Untitled Note');
      });

      test('should handle whitespace content', () {
        const content = '   \n\n  ';
        final title = StringUtils.generateTitleFromContent(content);

        expect(title, 'Untitled Note');
      });
    });
  });
}
