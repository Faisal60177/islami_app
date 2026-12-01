import 'package:flutter/widgets.dart';

import 'app_localizations.dart';
import 'l10n_lookup.dart';

export 'app_language.dart';
export 'app_localizations.dart';
export 'l10n_lookup.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  String get languageCode => Localizations.localeOf(this).languageCode;

  bool get isRtl => Directionality.of(this) == TextDirection.rtl;

  String digits(Object value) => localizeDigits(value, languageCode);

  String hijriMonth(int month) => l10n.byKey('hijri_month_$month');
}

const Map<String, String> _digitSets = {
  'ar': '٠١٢٣٤٥٦٧٨٩',
  'ur': '٠١٢٣٤٥٦٧٨٩',
  'bn': '০১২৩৪৫৬৭৮৯',
};

String localizeDigits(Object value, String languageCode) {
  final text = value.toString();
  final set = _digitSets[languageCode];
  if (set == null) return text;
  final out = StringBuffer();
  for (final unit in text.runes) {
    final d = unit - 0x30;
    out.write(d >= 0 && d <= 9 ? set[d] : String.fromCharCode(unit));
  }
  return out.toString();
}