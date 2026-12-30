import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';
import '../models/understanding_preview.dart';

class OriginalAnswerCard extends StatelessWidget {
  const OriginalAnswerCard(this.title, {super.key, this.action});
  final String title;
  final Widget? action;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final compact = action != null;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: LakuSpacing.s16,
        vertical: compact ? 12 : 16,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(LakuRadius.r16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          SizedBox(height: compact ? 4 : 8),
          Text(
            UnderstandingPreview.answer,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              letterSpacing: 0,
            ),
          ),
          SizedBox(height: compact ? 4 : 8),
          ?action,
        ],
      ),
    );
  }
}
