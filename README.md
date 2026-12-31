# Rafiqun — Salah Rakat & Sujud Counter

Hands-free Flutter prayer companion designed to lie flat in the **center of the prayer mat** (between your **Feet** at the bottom and your **Head** spot at the top) and count down **Rakat** and **Sujud** automatically.

## Prayer Mat Placement

```text
+-----------------------+
|          (O)          |  <-- Head (forehead touches mat naturally)
|                       |
|         [📱]          |  <-- Phone (face-up in center, under chest in Sujud)
|                       |
|        /\   /\        |  <-- Feet (standing in Qiyam)
+-----------------------+
```

## 3-Sensor Sujud Fusion Engine

1. **`Sensor.TYPE_PROXIMITY`** — Detects close chest/clothing (< 5 cm).
2. **`Sensor.TYPE_LIGHT`** — Measures ambient lux drop when your torso forms a canopy ~10–25 cm over the phone in *Sujud*, adapting dynamically to room lighting while standing in *Qiyam*.
3. **`CameraX` / `Camera2` (Android) & `AVFoundation` (iOS)** — Analyzes the front camera's Y-plane luminance and dark-frame coverage locally in memory (never records or stores images) to distinguish close *Sujud* occlusion from higher *Ruku* (~85–100 cm).
4. **Screen Tap Fallback** — Optional large tap area + Undo / +1 Sujud controls.

## Features

- **5 Daily Fard & Extra Prayers**: Fajr (2), Dhuhr (4), Asr (4), Maghrib (3), Isha (4), plus Sunnah (2 & 4), Witr (3 & 1), Tahajjud (2), Nafl (2), Tarawih (2), and Custom Rakat presets.
- **Glanceable Countdown**: Giant low-glare OLED numbers counting down **Rakat Remaining**, **Sujud Left (This Rakat)**, and **Total Sujud Left**.
- **Tashahhud Guidance**: Highlights **1st Tashahhud (At-Tahiyyat)** after the 2nd Rakat (for 3+ Rakat prayers) and **Final Tashahhud & Tasleem** upon completion.
- **Daily 5-Prayer Tracker & History**: Automatically logs completed prayers.

## Running, Testing & Building Versioned Release APK

```bash
flutter analyze
flutter test
powershell -ExecutionPolicy Bypass -File .\scripts\build_release_apk.ps1
```

Running `scripts\build_release_apk.ps1` automatically increments the app version in `pubspec.yaml` and `lib/models/app_version.dart`, builds the release APK, and outputs `build\app\outputs\flutter-apk\Rafiqun-v<version>.apk`.
