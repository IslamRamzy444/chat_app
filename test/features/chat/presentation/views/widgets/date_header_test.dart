import 'package:chat_app/features/chat/presentation/views/widgets/date_header.dart';
import 'package:chat_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final tNow = DateTime(2026, 12, 11, 15, 0);

  Widget wrap(DateTime date, {DateTime? now}) => MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: DateHeader(date: date, now: now ?? tNow)),
  );

  group('DateHeader', () {
    testWidgets('shows "Today" for a date on the current day', (tester) async {
      await tester.pumpWidget(wrap(DateTime(2026, 12, 11, 0, 1)));

      expect(find.text('Today'), findsOneWidget);
    });

    testWidgets('shows "Yesterday" for the previous day', (tester) async {
      await tester.pumpWidget(wrap(DateTime(2026, 12, 10, 23, 59)));

      expect(find.text('Yesterday'), findsOneWidget);
    });

    testWidgets('shows "Yesterday" across a month boundary', (tester) async {
      await tester.pumpWidget(
        wrap(DateTime(2026, 11, 30, 20, 0), now: DateTime(2026, 12, 1, 8, 0)),
      );

      expect(find.text('Yesterday'), findsOneWidget);
    });

    testWidgets('shows the full date for older days', (tester) async {
      await tester.pumpWidget(wrap(DateTime(2026, 12, 9, 12, 0)));

      expect(find.text('9 December 2026'), findsOneWidget);
    });

    testWidgets('shows the year for dates in previous years', (tester) async {
      await tester.pumpWidget(wrap(DateTime(2025, 12, 11, 12, 0)));

      expect(find.text('11 December 2025'), findsOneWidget);
    });
  });
}
