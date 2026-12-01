import 'dart:convert';
import 'dart:io';

const _templateCode = 'en';

const List<List<String>> _textFixes = [
  ["Al-quran_tilawat", "Al-Qur'an"],
  ['quran_tilawat', 'Quran'],
];

const Map<String, String> _germanFixes = {
  'category': 'Kategorie',
  'all': 'Alle',
  'favorite': 'Favorit',
  'bookmark': 'Lesezeichen',
  'search_duas': 'Duas suchen...',
  'no_bookmark_yet': 'Noch keine Lesezeichen',
  'no_bookmark_desc':
  'Tippe bei einem Dua auf das Lesezeichen-Symbol, um es hier zu speichern',
  'no_results_found': 'Keine Ergebnisse gefunden',
  'try_different_search': 'Versuche einen anderen Suchbegriff',
  'no_favorites_yet': 'Noch keine Favoriten',
  'no_favorites_desc':
  'Tippe bei einem Dua auf das Herz, um es hier zu speichern',
  'loading_duas': 'Duas werden geladen...',
  'no_duas_found': 'Keine Duas gefunden',
  'no_duas_in_category': 'Keine Duas in dieser Kategorie',
  'no_categories_found': 'Keine Kategorien gefunden',
  'categories': 'Kategorien',
  'view_all': 'Alle anzeigen',
  'added_to_favorites': 'Zu Favoriten hinzugefügt',
  'removed_from_favorites': 'Aus Favoriten entfernt',
  'added_to_bookmarked': 'Zu Lesezeichen hinzugefügt',
  'removed_from_bookmark': 'Aus Lesezeichen entfernt',
  'reference': 'Quelle',
  'copied_to_clipboard': 'In die Zwischenablage kopiert',
  'sharing': 'Wird geteilt…',
  'unfavorite': 'Aus Favoriten entfernen',
  'remove_bookmark': 'Lesezeichen entfernen',
  'copy': 'Kopieren',
  'share': 'Teilen',
  'copy_dua': 'Dua kopieren',
  'share_dua': 'Dua teilen',
  'transliteration': 'Transliteration',
  'translation': 'Übersetzung',
  'description': 'Beschreibung',
  'reference_label': 'QUELLE',
  'playing_recitation': 'Rezitation wird abgespielt…',
  'listen_to_recitation': 'Rezitation anhören',
  'duas_adhkar': 'Duas & Adhkar',
  'saved': 'Gespeichert',
  'duas': 'Duas',
};

void main(List<String> args) {
  final input = args.isNotEmpty ? args[0] : 'lib/core/l10n/app_localizations.dart';
  final outDir = args.length > 1 ? args[1] : 'lib/core/l10n';

  final file = File(input);
  if (!file.existsSync()) {
    stderr.writeln('Input file not found: $input');
    exit(1);
  }

  final languages = _parseLanguages(file.readAsStringSync());
  if (!languages.containsKey(_templateCode)) {
    stderr.writeln('Template language "$_templateCode" not found.');
    exit(1);
  }

  for (final entry in languages.entries) {
    for (final k in entry.value.keys.toList()) {
      var v = entry.value[k]!;
      for (final fix in _textFixes) {
        v = v.replaceAll(fix[0], fix[1]);
      }
      entry.value[k] = v;
    }
  }
  languages['de']?.addAll(_germanFixes);

  Directory(outDir).createSync(recursive: true);
  final enKeys = languages[_templateCode]!.keys.toList();
  const encoder = JsonEncoder.withIndent('  ');

  for (final entry in languages.entries) {
    final code = entry.key;
    final data = entry.value;
    final arb = <String, dynamic>{'@@locale': code};
    final missing = <String>[];

    for (final key in enKeys) {
      final value = data[key];
      if (value == null) {
        missing.add(key);
      } else {
        arb[_camel(key)] = value;
      }
    }

    File('$outDir/app_$code.arb')
        .writeAsStringSync('${encoder.convert(arb)}\n');

    stdout.writeln(
      'app_$code.arb  ->  ${arb.length - 1} keys'
          '${missing.isEmpty ? '' : '   (missing, falls back to en: ${missing.join(', ')})'}',
    );
  }

  _writeLookup(enKeys, '$outDir/l10n_lookup.dart');
  stdout.writeln('\nDone. Next: flutter pub get  (or flutter gen-l10n)');
}

Map<String, Map<String, String>> _parseLanguages(String src) {
  final start = src.indexOf('_translations');
  if (start == -1) {
    stderr.writeln('`_translations` map not found in input file.');
    exit(1);
  }
  final end = src.indexOf('\n};', start);
  final body = src.substring(start, end == -1 ? src.length : end);

  final header = RegExp(r"^  '([a-z]{2})': \{", multiLine: true);
  final pair = RegExp(
    r"""'([^'\\]+)'\s*:\s*(?:'((?:\\.|[^'\\])*)'|"((?:\\.|[^"\\])*)")""",
  );
  final heads = header.allMatches(body).toList();
  final result = <String, Map<String, String>>{};

  for (var i = 0; i < heads.length; i++) {
    final blockStart = heads[i].end;
    final blockEnd = i + 1 < heads.length ? heads[i + 1].start : body.length;
    final block = body.substring(blockStart, blockEnd);
    final map = <String, String>{};
    for (final m in pair.allMatches(block)) {
      final key = m.group(1)!;
      if (RegExp(r'^\d$').hasMatch(key)) continue;
      map[key] = _unescape(m.group(2) ?? m.group(3)!);
    }
    result[heads[i].group(1)!] = map;
  }
  return result;
}

String _unescape(String s) => s.replaceAllMapped(
  RegExp(r'\\(.)'),
      (m) => m[1] == 'n' ? '\n' : m[1]!,
);

String _camel(String key) {
  final parts = key.split('_');
  return parts.first +
      parts
          .skip(1)
          .map((p) => p.isEmpty ? '' : p[0].toUpperCase() + p.substring(1))
          .join();
}

void _writeLookup(List<String> keys, String path) {
  final b = StringBuffer()
    ..writeln('// GENERATED by tool/migrate_to_arb.dart - safe to edit by hand.')
    ..writeln("import 'app_localizations.dart';")
    ..writeln()
    ..writeln('extension AppLocalizationsLookup on AppLocalizations {')
    ..writeln('  String byKey(String key) {')
    ..writeln('    switch (key) {');
  for (final k in keys) {
    b.writeln("      case '$k':");
    b.writeln('        return ${_camel(k)};');
  }
  b
    ..writeln('      default:')
    ..writeln('        return key;')
    ..writeln('    }')
    ..writeln('  }')
    ..writeln('}');
  File(path).writeAsStringSync(b.toString());
}