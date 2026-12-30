import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';

class UnderstandingEditor extends StatelessWidget {
  const UnderstandingEditor({
    super.key,
    required this.label,
    required this.value,
    required this.count,
    this.minimum,
  });
  final String label, value, count;
  final String? minimum;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Focus(
            canRequestFocus: false,
            child: Builder(
              builder: (context) {
                final focused = Focus.of(context).hasFocus;
                return Container(
                  constraints: const BoxConstraints(minHeight: 120),
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(LakuRadius.r12),
                    border: Border.all(
                      color: focused
                          ? theme.colorScheme.primary
                          : theme.colorScheme.outline,
                      width: focused ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ExcludeSemantics(
                              child: Text(
                                label,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: muted,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Semantics(
                              label: label,
                              child: TextFormField(
                                initialValue: value,
                                style: theme.textTheme.bodyMedium,
                                maxLines: null,
                                decoration: const InputDecoration.collapsed(
                                  hintText: null,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.edit_outlined,
                        color: theme.colorScheme.primary,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            alignment: minimum == null
                ? WrapAlignment.end
                : WrapAlignment.spaceBetween,
            spacing: 8,
            children: [
              if (minimum case final text?)
                Text(
                  text,
                  style: theme.textTheme.labelMedium?.copyWith(color: muted),
                ),
              Text(
                count,
                style: theme.textTheme.bodySmall?.copyWith(color: muted),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
