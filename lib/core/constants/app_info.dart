import 'package:package_info_plus/package_info_plus.dart';

abstract final class AppInfo {
  static PackageInfo? _cache;

  static Future<void> init() async {
    _cache ??= await PackageInfo.fromPlatform();
  }

  static PackageInfo get _info =>
      _cache ?? (throw StateError('AppInfo.init() must be called before use'));

  static String get version => _info.version;
  static String get buildNumber => _info.buildNumber;
  static String get appName => _info.appName;
  static String get versionWithBuild => 'Version $version (Build $buildNumber)';
}