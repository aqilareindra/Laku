import 'package:flutter/material.dart';

import '../../core/theme/laku_colors.dart';
import '../../core/theme/laku_dimensions.dart';

class MainMenuRow extends StatelessWidget {
  const MainMenuRow(this.label, this.icon, {super.key});
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Semantics(
      button: true,
      enabled: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: theme.extension<LakuSemanticColors>()!.successSoft,
                borderRadius: BorderRadius.circular(LakuRadius.r12),
              ),
              child: Icon(icon, color: colors.primary),
            ),
            const SizedBox(width: LakuSpacing.s16),
            Expanded(child: Text(label, style: theme.textTheme.titleMedium)),
            Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
            const SizedBox(width: LakuSpacing.s4),
          ],
        ),
      ),
    );
  }
}
