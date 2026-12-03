import 'package:stats/src/public/enum/stats_granularity.dart';
import 'package:stats/src/public/model/stats_bucket.dart';

abstract interface class StatsPublicApi {
  
  Future<List<StatsBucket>> queryBuckets({
    required String profileId,
    required DateTime from,
    required DateTime to,
    required StatsGranularity granularity,
  });

}
