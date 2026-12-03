import 'package:material_ui/material_ui.dart';
import 'package:profile/l10n/profile_localizations.dart';

import 'package:core/core.dart';
import 'package:profile/src/public/model/profile_stats_report.dart';

import 'progress_summary_item.dart';


class const ProgressSummary({
  required final ProfileStatsReport before,
  required final ProfileStatsReport after,
  super.key,
}) extends StatefulWidget {
  @override
  State<ProgressSummary> createState() => _ProgressSummaryState();
}

class _ProgressSummaryState extends State<ProgressSummary> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: DesignSpec.space24),
      child: Row(
        mainAxisAlignment: .center,
        mainAxisSize: MainAxisSize.max,        
        children: [
          ProgressSummaryItem(
            key: const Key('progress_summary_sessions'),
            oldValue: widget.before.completedSessionsCount,
            newValue: widget.after.completedSessionsCount,
            label: ProfileLocalizations.of(context).sessionsPlural(
              widget.after.completedSessionsCount
            ),
            animationDelay: Durations.short1,
          ),
          Gap.flexible(size: DesignSpec.space48),
          ProgressSummaryItem(
            key: const Key('progress_summary_minutes'),
            oldValue: widget.before.completedMinutesCount,
            newValue: widget.after.completedMinutesCount,
            label: ProfileLocalizations.of(context).minutesPlural(
              widget.after.completedMinutesCount
            ),
            animationDelay: Durations.medium1,
          ),
          Gap.flexible(size: DesignSpec.space48),
          ProgressSummaryItem(
            key: const Key('progress_summary_days'),
            oldValue: widget.before.completedDaysCount,
            newValue: widget.after.completedDaysCount,
            label: ProfileLocalizations.of(context).daysPlural(
              widget.after.completedDaysCount
            ),
            animationDelay: Durations.long1,
          )
        ],
      ),
    );
  }

}
