import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'dev/preview/preview_gallery_app.dart';

void main() {
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString('assets/fonts/figtree/OFL.txt');
    yield LicenseEntryWithLineBreaks(const ['Figtree'], license);
  });
  runApp(const PreviewGalleryApp());
}
