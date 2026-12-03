import 'package:profile/src/domain/entity/milestone_progress_entity.dart';
import 'package:profile/src/public/model/milestone_progress.dart';

extension MilestoneProgressEntityMapper on MilestoneProgressEntity {
	MilestoneProgress toApi() {
		return MilestoneProgress(
			completedDaysCount: completedDaysCount,
			targetDaysCount: targetDaysCount,
		);
	}
}

extension MilestoneProgressMapper on MilestoneProgress {
  MilestoneProgressEntity toDomain() {
    return MilestoneProgressEntity(
      completedDaysCount: completedDaysCount,
      targetDaysCount: targetDaysCount,
    );
  }
}

