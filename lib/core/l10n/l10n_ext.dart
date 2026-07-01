import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';

/// ช่วยเรียกข้อความแปลสั้น ๆ: `context.l10n.save`
/// (AppLocalizations ถูกสร้างโดย flutter gen-l10n จากไฟล์ lib/l10n/*.arb)
extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
