import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:core/core.dart';

@widgetbook.UseCase(
  name: 'Empty',
  type: AppMessageDisplay,
  path: '[Core]/presentation/view/',
)
Widget buildAppMessageDisplayEmpty(BuildContext context) {
  final compact = context.knobs.boolean(label: 'Compact', initialValue: false);
  final showText = context.knobs.boolean(label: 'Show text', initialValue: true);

  return AppMessageDisplay.empty(
    headline: context.knobs.string(label: 'Headline', initialValue: 'Nothing here yet'),
    text: showText ? 'Your finished sessions will appear here.' : null,
    compact: compact,
  );
}

@widgetbook.UseCase(
  name: 'Success',
  type: AppMessageDisplay,
  path: '[Core]/presentation/view/',
)
Widget buildAppMessageDisplaySuccess(BuildContext context) {
  final compact = context.knobs.boolean(label: 'Compact', initialValue: false);
  final showAction = context.knobs.boolean(label: 'Show action', initialValue: true);

  return AppMessageDisplay.success(
    headline: context.knobs.string(label: 'Headline', initialValue: 'Your profile was deleted'),
    actionText: showAction ? 'Okay' : null,
    onAction: showAction ? () {} : null,
    compact: compact,
  );
}
