import 'package:chat_app/core/utils/date_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppDateUtils.isSameDay', () {
    test('true for different times on the same day', () {
      expect(
        AppDateUtils.isSameDay(DateTime(2026, 12, 11, 0, 5), DateTime(2026, 12, 11, 23, 59)),
        isTrue,
      );
    });
    test('false for consecutive days close to midnight', () {
      expect(
        AppDateUtils.isSameDay(DateTime(2026, 12, 10, 23, 59), DateTime(2026, 12, 11, 0, 1)),
        isFalse,
      );
    });
    test('false for same day and month in different years', () {
      expect(
        AppDateUtils.isSameDay(DateTime(2025, 12, 11), DateTime(2026, 12, 11)),
        isFalse,
      );
    });
  });

  group('AppDateUtils.isYesterday', () {
    test('true for the previous day', () {
      expect(AppDateUtils.isYesterday(DateTime(2026, 12, 10, 18), DateTime(2026, 12, 11, 9)), isTrue);
    });
    test('works across month boundaries', () {
      expect(AppDateUtils.isYesterday(DateTime(2026, 11, 30), DateTime(2026, 12, 1)), isTrue);
    });
    test('false for today and for two days ago', () {
      expect(AppDateUtils.isYesterday(DateTime(2026, 12, 11), DateTime(2026, 12, 11)), isFalse);
      expect(AppDateUtils.isYesterday(DateTime(2026, 12, 9), DateTime(2026, 12, 11)), isFalse);
    });
  });
}
