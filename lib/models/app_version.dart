/// Auto-synchronized with `pubspec.yaml` by `scripts/build_release_apk.ps1`.
class AppVersionInfo {
  const AppVersionInfo._();

  static const String appName = 'Rafiqun';
  static const String versionName = '1.1.9';
  static const int buildNumber = 11;

  static String formatShort(String version) => 'v$version';

  static String formatFull(String version, int build) =>
      '$appName v$version (Build $build)';
}
