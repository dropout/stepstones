import 'package:material_ui/material_ui.dart';

import 'package:core/src/presentation/design_spec.dart';

/// Stacks dialog buttons vertically at full width so long labels never truncate.
///
/// List the buttons top to bottom: secondary first, primary last.
class DialogActions extends StatelessWidget {
  final List<Widget> children;

  const DialogActions({
    required this.children,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: DesignSpec.space4,
      children: children,
    );
  }
}
