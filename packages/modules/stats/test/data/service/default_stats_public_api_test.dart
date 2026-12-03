import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:stats/src/data/service/default_stats_public_api.dart';
import 'package:stats/src/domain/entity/stats_bucket_entity.dart';
import 'package:stats/src/domain/enum/stats_entity_granularity.dart';
import 'package:stats/src/public/enum/stats_granularity.dart';
import 'package:stats/src/public/model/stats_bucket.dart';

import '../../stats_mock_definitions.dart';


void main() {
  late MockStatisticsRepository statisticsRepository;
  late DefaultStatsPublicApi api;

  setUp(() {
    statisticsRepository = MockStatisticsRepository();
    api = DefaultStatsPublicApi(
      statisticsRepository: statisticsRepository,
    );
  });

  group('DefaultStatsPublicApi.queryBuckets', () {
    test(
      'queries repository with mapped granularity and maps result to api buckets',
      () async {
        const profileId = 'profile-2';
        final from = DateTime(2026, 2, 1);
        final to = DateTime(2026, 2, 28);
        final entities = <StatsBucketEntity>[
          StatsBucketEntity.day(
            id: '2026-02-01',
            startDate: DateTime(2026, 2, 1),
            minutesCount: 30,
            sessionCount: 2,
          ),
        ];

        when(
          () => statisticsRepository.queryBuckets(
            profileId,
            from: from,
            to: to,
            granularity: StatsEntityGranularity.days,
          ),
        ).thenAnswer((_) async => entities);

        final result = await api.queryBuckets(
          profileId: profileId,
          from: from,
          to: to,
          granularity: StatsGranularity.days,
        );

        expect(
          result,
          equals(<StatsBucket>[
            StatsBucket.day(
              id: '2026-02-01',
              startDate: DateTime(2026, 2, 1),
              minutesCount: 30,
              sessionCount: 2,
            ),
          ]),
        );
        verify(
          () => statisticsRepository.queryBuckets(
            profileId,
            from: from,
            to: to,
            granularity: StatsEntityGranularity.days,
          ),
        ).called(1);
      },
    );

    test('forwards repository errors', () async {
      const profileId = 'profile-2';
      final from = DateTime(2026, 3, 1);
      final to = DateTime(2026, 3, 31);
      final error = Exception('query failed');

      when(
        () => statisticsRepository.queryBuckets(
          profileId,
          from: from,
          to: to,
          granularity: StatsEntityGranularity.months,
        ),
      ).thenThrow(error);

      expect(
        () => api.queryBuckets(
          profileId: profileId,
          from: from,
          to: to,
          granularity: StatsGranularity.months,
        ),
        throwsA(same(error)),
      );
    });
  });
}
