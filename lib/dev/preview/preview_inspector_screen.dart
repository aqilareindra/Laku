import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:flutter/services.dart';

class PreviewInspectorScreen extends StatelessWidget {
  const PreviewInspectorScreen({super.key, required this.builder});

  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) {
    void returnToGallery() => Navigator.of(context).pop();

    // Keep the entire viewport available to the preview, including its insets.
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): returnToGallery,
      },
      child: Focus(
        autofocus: true,
        child: Semantics(
          container: true,
          explicitChildNodes: true,
          customSemanticsActions: {
            const CustomSemanticsAction(label: 'Kembali ke galeri'):
                returnToGallery,
          },
          child: Builder(builder: builder),
        ),
      ),
    );
  }
}
