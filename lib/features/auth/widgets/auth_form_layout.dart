import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';
import 'auth_button.dart';
import 'auth_preview_button.dart';

class AuthFormLayout extends StatelessWidget {
  const AuthFormLayout({
    super.key,
    required this.alignment,
    required this.children,
    required this.primaryLabel,
    required this.prompt,
    required this.secondaryLabel,
  });

  final Alignment alignment;
  final List<Widget> children;
  final String primaryLabel;
  final String prompt;
  final String secondaryLabel;

  @override
  Widget build(BuildContext context) {
    final margin = MediaQuery.sizeOf(context).width < 600
        ? LakuSpacing.s16
        : LakuSpacing.s24;
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  margin,
                  LakuSpacing.s12,
                  margin,
                  LakuSpacing.s16,
                ),
                child: Align(
                  alignment: alignment,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ...children,
                      AuthPreviewButton(
                        primaryLabel,
                        variant: AuthButtonVariant.filled,
                        expanded: true,
                      ),
                      const SizedBox(height: LakuSpacing.s20),
                      Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            prompt,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          AuthPreviewButton(
                            secondaryLabel,
                            minWidth: 54,
                            horizontalPadding: 0,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
