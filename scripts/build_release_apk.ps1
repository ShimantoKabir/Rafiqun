param(
    [ValidateSet("patch", "minor", "major")]
    [string]$Bump = "patch"
)

$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $PSScriptRoot
$pubspecPath = Join-Path $projectRoot "pubspec.yaml"
$appVersionDartPath = Join-Path $projectRoot "lib\models\app_version.dart"

$pubspecContent = Get-Content -Raw -Path $pubspecPath
if ($pubspecContent -notmatch "(?m)^version:\s*(\d+)\.(\d+)\.(\d+)\+(\d+)\s*$") {
    throw "Could not parse 'version: X.Y.Z+N' in $pubspecPath"
}

$major = [int]$Matches[1]
$minor = [int]$Matches[2]
$patch = [int]$Matches[3]
$build = [int]$Matches[4]

switch ($Bump) {
    "major" {
        $major++
        $minor = 0
        $patch = 0
    }
    "minor" {
        $minor++
        $patch = 0
    }
    "patch" {
        $patch++
    }
}
$build++

$newVersionName = "$major.$minor.$patch"
$newFullVersion = "$newVersionName+$build"

Write-Host "Bumping Rafiqun version to v$newVersionName (Build $build)..." -ForegroundColor Cyan

$updatedPubspec = [regex]::Replace(
    $pubspecContent,
    "(?m)^version:\s*\d+\.\d+\.\d+\+\d+\s*$",
    "version: $newFullVersion"
)
Set-Content -Path $pubspecPath -Value $updatedPubspec -NoNewline -Encoding UTF8

$dartContent = @"
/// Auto-synchronized with ``pubspec.yaml`` by ``scripts/build_release_apk.ps1``.
class AppVersionInfo {
  const AppVersionInfo._();

  static const String appName = 'Rafiqun';
  static const String versionName = '$newVersionName';
  static const int buildNumber = $build;

  static String formatShort(String version) => 'v`$version';

  static String formatFull(String version, int build) =>
      '`$appName v`$version (Build `$build)';
}
"@
Set-Content -Path $appVersionDartPath -Value $dartContent -Encoding UTF8

Push-Location $projectRoot
try {
    flutter build apk --release
    if ($LASTEXITCODE -ne 0) {
        throw "flutter build apk --release failed with exit code $LASTEXITCODE"
    }

    $apkDir = Join-Path $projectRoot "build\app\outputs\flutter-apk"
    $rawApk = Join-Path $apkDir "app-release.apk"
    $versionedApk = Join-Path $apkDir "Rafiqun-v$newVersionName.apk"

    if (-not (Test-Path $rawApk)) {
        throw "Expected release APK not found at $rawApk"
    }

    Copy-Item -Path $rawApk -Destination $versionedApk -Force
    $item = Get-Item $versionedApk
    $sizeMb = [math]::Round($item.Length / 1MB, 1)
    Write-Host "Built versioned APK: $($item.FullName) ($sizeMb MB)" -ForegroundColor Green
} finally {
    Pop-Location
}
