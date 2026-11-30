import 'package:flutter/material.dart';

/// Widget interno que organiza las acciones del pie de `StratumDialog`.
class DialogActions extends StatelessWidget {
  /// Crea la barra de acciones del diálogo.
  const DialogActions({
    super.key,
    required this.actions,
    required this.alignment,
    required this.spacing,
    required this.expandActions,
  });

  final List<Widget> actions;
  final MainAxisAlignment alignment;
  final double spacing;
  final bool expandActions;

  @override
  Widget build(BuildContext context) {
    if (actions.isEmpty) return const SizedBox.shrink();

    if (expandActions) {
      return Row(
        children: [
          for (var i = 0; i < actions.length; i++) ...[
            if (i > 0) SizedBox(width: spacing),
            Expanded(child: actions[i]),
          ],
        ],
      );
    }

    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: _toWrapAlignment(alignment),
        spacing: spacing,
        runSpacing: spacing,
        children: actions,
      ),
    );
  }

  WrapAlignment _toWrapAlignment(MainAxisAlignment alignment) {
    return switch (alignment) {
      MainAxisAlignment.start => WrapAlignment.start,
      MainAxisAlignment.end => WrapAlignment.end,
      MainAxisAlignment.center => WrapAlignment.center,
      MainAxisAlignment.spaceBetween => WrapAlignment.spaceBetween,
      MainAxisAlignment.spaceAround => WrapAlignment.spaceAround,
      MainAxisAlignment.spaceEvenly => WrapAlignment.spaceEvenly,
    };
  }
}