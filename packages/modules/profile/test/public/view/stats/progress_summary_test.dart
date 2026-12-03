import 'package:faker/faker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:core/core.dart';
import 'package:profile/profile.dart';
import 'package:profile/src/data/datasource/faker_profile_extension.dart';
import 'package:profile/src/public/view/stats/progress_summary_item.dart';

import '../../../profile_test_helper.dart';


// Helper to get the Type of a generic class
// This is to make a generic widget class work with find.byType
Type typeOf<T>() => T;

void main() {

  late MockServices mockServices;
  late MockCrashlyticsService mockCrashlyticsService;

  setUpAll(() async {
    mockServices = MockServices();
    mockCrashlyticsService = MockCrashlyticsService();

    when(() => mockServices.crashlyticsService)
      .thenReturn(mockCrashlyticsService);
  });

  group('ProgressSummaryTest', () {

    testWidgets('can be created with its default values', (WidgetTester tester) async {

      final before = Faker().createProfile().statsReport;
      final after = before.copyWith(
        completedSessionsCount: before.completedSessionsCount + 1,
        completedMinutesCount: before.completedMinutesCount + 20,
        completedDaysCount: before.completedDaysCount + 1,
        milestoneProgress: before.milestoneProgress.copyWith(
          completedDaysCount: 3,
          targetDaysCount: 7,
        ),
      );

      await tester.pumpWidget(
        ProfileTestHelper.withLocalizationProvider(
          ProgressSummary(
            before: before,
            after: after,
          ),
        )
      );
      await tester.pumpAndSettle(Duration(seconds: 5));

      // Sessions
      final sessionsSummaryItem =
        tester.widget(find.byKey(const Key('progress_summary_sessions')))
        as ProgressSummaryItem;
      expect(
        sessionsSummaryItem.oldValue,
        before.completedSessionsCount
      );
      expect(
        sessionsSummaryItem.newValue,
        after.completedSessionsCount
      );

      // Minutes
      final minutesSummaryItem =
        tester.widget(find.byKey(const Key('progress_summary_minutes')))
        as ProgressSummaryItem;
      expect(
        minutesSummaryItem.oldValue,
        before.completedMinutesCount
      );
      expect(
        minutesSummaryItem.newValue,
        after.completedMinutesCount
      );

      // Days
      final daysSummaryItem =
        tester.widget(find.byKey(const Key('progress_summary_days')))
        as ProgressSummaryItem;
      expect(
        daysSummaryItem.oldValue,
        before.completedDaysCount
      );
      expect(
        daysSummaryItem.newValue,
        after.completedDaysCount
      );

    });

  }); // eof group
} // eof main
