// Run from the project root:  dart apply_location_updates.dart
// Updates the location page and home page. Nothing is written unless
// every edit can be applied. Originals are saved as *.bak
import 'dart:io';

const imports = 'package:muslim_app';

const permissionDeniedUi = r'''if (state is LocationPermissionDenied)
                                      _buildPermissionDenied(
                                        context,
                                        state.access,
                                        sw,
                                        l10n,
                                        theme,
                                      ),

                                    if (state is LocationError) ...[
                                      Text(
                                        state.message,
                                        style: TextStyle(color: theme.danger),
                                      ),
                                      TextButton(
                                        onPressed: () => context
                                            .read<LocationCubit>()
                                            .getGPSLocation(),
                                        child: const Text('Try again'),
                                      ),
                                    ],''';

const permissionDeniedWidget = r'''Widget _buildPermissionDenied(
    BuildContext context,
    LocationAccess access,
    double sw,
    AppLocalizations l10n,
    AppThemeOption theme,
  ) {
    final (title, buttonText) = switch (access) {
      LocationAccess.serviceDisabled => (
        'Location is turned off',
        'Turn on location',
      ),
      LocationAccess.deniedForever => (
        l10n.locationPermissionDeniedTitle,
        'Open app settings',
      ),
      _ => (l10n.locationPermissionDeniedTitle, 'Try again'),
    };

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(sw * 0.06),
      decoration: BoxDecoration(
        color: Colors.redAccent.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(sw * 0.05),
        border: Border.all(
          color: Colors.redAccent.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.location_off_rounded,
            color: Colors.redAccent.shade100,
            size: sw * 0.12,
          ),
          SizedBox(height: sw * 0.03),
          Text(
            title,
            style: TextStyle(
              color: theme.textHigh,
              fontSize: sw * 0.045,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: sw * 0.015),
          Text(
            l10n.enableGpsPermissionDesc,
            style: TextStyle(color: theme.textLow, fontSize: sw * 0.037),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: sw * 0.04),
          ElevatedButton(
            onPressed: () =>
                context.read<LocationCubit>().openSettingsFor(access),
            child: Text(buttonText),
          ),
        ],
      ),
    );
  }

  ''';

const onRefresh = r'''onRefresh: () async {
                final locationCubit = context.read<LocationCubit>();
                final alarmCubit = context.read<AlarmCubit>();
                await locationCubit.getGPSLocation();

                final result = locationCubit.state;
                String message = 'Could not get your location';
                Color color = theme.danger;
                SnackBarAction? action;

                if (result is LocationLoaded) {
                  await locationCubit.saveCurrentLocation();
                  await alarmCubit.onLocationUpdated(
                    location: result.location,
                    timeZoneName: result.location.timeZone,
                  );
                  message = l10n.locationUpdatedSuccessfully;
                  color = accent;
                } else {
                  if (result is LocationPermissionDenied) {
                    message = result.access == LocationAccess.serviceDisabled
                        ? 'Location is turned off'
                        : l10n.permissionDenied;
                    if (result.access != LocationAccess.denied) {
                      action = SnackBarAction(
                        label: 'Settings',
                        textColor: Colors.white,
                        onPressed: () =>
                            locationCubit.openSettingsFor(result.access),
                      );
                    }
                  }
                  // keep showing the saved location on Home
                  await locationCubit.loadSavedLocation();
                }

                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(message),
                    backgroundColor: color,
                    action: action,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              ''';

Never fail(String message) {
  stderr.writeln('ERROR: $message\nNo files were changed.');
  exit(1);
}

File findFile(String marker) {
  final matches = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'))
      .where((f) => f.readAsStringSync().contains(marker))
      .toList();
  if (matches.length != 1) {
    fail('expected one file with "$marker", found ${matches.length}.');
  }
  return matches.single;
}

String addImport(String code, String path) {
  final line = "import '$imports/$path';";
  if (code.contains(line)) return code;
  final existing = RegExp(r'^import .*;$', multiLine: true).allMatches(code);
  if (existing.isEmpty) return '$line\n$code';
  final end = existing.last.end;
  return code.replaceRange(end, end, '\n$line');
}

String replaceOnce(String code, Pattern pattern, String text, String name) {
  if (pattern.allMatches(code).length != 1) fail('could not locate $name.');
  return code.replaceFirst(pattern, text);
}

/// Replaces everything from [start] up to (not including) [end].
String replaceBlock(String code, String start, String end, String text) {
  final from = code.indexOf(start);
  final to = from < 0 ? -1 : code.indexOf(end, from);
  if (to < 0) fail('could not locate the block "$start".');
  return code.replaceRange(from, to, text);
}

String updateLocationPage(String code) {
  code = addImport(code, 'core/services/permission_service.dart');

  if (!RegExp(r'_buildPermissionDenied\(\s*context,').hasMatch(code)) {
    code = replaceBlock(
      code,
      'Widget _buildPermissionDenied(',
      'Widget _buildSaveButton(',
      permissionDeniedWidget,
    );
    code = replaceOnce(
      code,
      RegExp(
        r'if \(state is LocationPermissionDenied\)\s*'
        r'_buildPermissionDenied\(\s*sw,\s*l10n,\s*theme,?\s*\),',
      ),
      permissionDeniedUi,
      'the permission denied call',
    );
  }
  return code;
}

String updateHomePage(String code) {
  code = addImport(code, 'core/services/permission_service.dart');
  code = addImport(code, 'features/alarm/presentation/cubit/alarm_cubit.dart');

  if (!code.contains('await locationCubit.getGPSLocation();')) {
    code = replaceBlock(
      code,
      'onRefresh: () async {',
      'child: SingleChildScrollView(',
      onRefresh,
    );
  }
  return code;
}

void main() {
  if (!File('pubspec.yaml').existsSync()) {
    fail('run this from the project root (where pubspec.yaml is).');
  }

  final updates = <File, String Function(String)>{
    findFile('class _LocationPageState'): updateLocationPage,
    findFile('class _PrayerTimesPageState'): updateHomePage,
  };

  // Prepare every change first, then write.
  final results = <File, (String, String)>{};
  updates.forEach((file, update) {
    final original = file.readAsStringSync();
    final crlf = original.contains('\r\n');
    var code = update(original.replaceAll('\r\n', '\n'));
    if (crlf) code = code.replaceAll('\n', '\r\n');
    results[file] = (original, code);
  });

  results.forEach((file, texts) {
    final (original, code) = texts;
    if (original == code) {
      stdout.writeln('Already up to date: ${file.path}');
      return;
    }
    File('${file.path}.bak').writeAsStringSync(original);
    file.writeAsStringSync(code);
    stdout.writeln('Updated: ${file.path}');
  });
}
