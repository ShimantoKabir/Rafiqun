import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:salah_rakat_counter/main.dart';
import 'package:salah_rakat_counter/models/prayer_models.dart';
import 'package:salah_rakat_counter/services/contracts.dart';
import 'package:salah_rakat_counter/services/salah_sensor_bridge.dart';
import 'package:salah_rakat_counter/services/sensor_fusion_detector.dart';
import 'package:salah_rakat_counter/view_models/app_view_model.dart';
import 'package:salah_rakat_counter/widgets/active_prayer/rakat_countdown_dial.dart';

class _NoOpWakelock implements IWakelockService {
  bool lastEnabled = false;

  @override
  Future<void> setEnabled(bool enabled) async {
    lastEnabled = enabled;
  }
}

class _RecordingHaptics implements IHapticService {
  int sujudPulses = 0;
  int rakatPulses = 0;
  int completePulses = 0;

  @override
  void onSujudCounted() => sujudPulses++;

  @override
  void onRakatCompleted() => rakatPulses++;

  @override
  void onPrayerCompleted() => completePulses++;

  @override
  void onUndo() {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('PrayerSessionState countdown & Tashahhud transitions', () {
    test('counts down 4-Rakat prayer (Dhuhr) with 1st and Final Tashahhud', () {
      final dhuhr = PrayerSpec.byId(PrayerPresetId.dhuhr);
      var state = PrayerSessionState.initial(dhuhr);

      expect(state.rakatsRemaining, 4);
      expect(state.sujudsRemainingInCurrentRakat, 2);
      expect(state.totalSujudsRemaining, 8);
      expect(state.currentRakat, 1);

      // Rakat 1, Sujud 1
      state = state.recordSujud(source: SujudTriggerSource.sensorFusion);
      expect(state.rakatsRemaining, 4);
      expect(state.sujudsRemainingInCurrentRakat, 1);
      expect(state.totalSujudsRemaining, 7);
      expect(state.postureHint, SalahPostureHint.sitBetweenSujud);

      // Rakat 1, Sujud 2 -> Rakat 1 done, stand for Rakat 2
      state = state.recordSujud(source: SujudTriggerSource.sensorFusion);
      expect(state.rakatsRemaining, 3);
      expect(state.currentRakat, 2);
      expect(state.sujudsRemainingInCurrentRakat, 2);
      expect(state.isSittingFirstTashahhud, isFalse);
      expect(state.postureHint, SalahPostureHint.standNextRakat);

      // Rakat 2, Sujud 1 & Sujud 2 -> Sit for 1st Tashahhud!
      state = state.recordSujud(source: SujudTriggerSource.sensorFusion);
      state = state.recordSujud(source: SujudTriggerSource.sensorFusion);
      expect(state.rakatsRemaining, 2);
      expect(state.totalSujudsRemaining, 4);
      expect(state.isSittingFirstTashahhud, isTrue);
      expect(state.postureHint, SalahPostureHint.sitFirstTashahhud);

      // Rakat 3 (2 Sujuds) + Rakat 4 (2 Sujuds) -> Final Tashahhud & Complete
      for (int i = 0; i < 4; i++) {
        state = state.recordSujud(source: SujudTriggerSource.sensorFusion);
      }
      expect(state.isComplete, isTrue);
      expect(state.rakatsRemaining, 0);
      expect(state.sujudsRemainingInCurrentRakat, 0);
      expect(state.totalSujudsRemaining, 0);
      expect(state.postureHint, SalahPostureHint.finalTashahhudComplete);

      // Undo restores last Sujud cleanly
      state = state.undoLastSujud();
      expect(state.isComplete, isFalse);
      expect(state.rakatsRemaining, 1);
      expect(state.sujudsRemainingInCurrentRakat, 1);
      expect(state.totalSujudsRemaining, 1);
    });

    test('2-Rakat Fajr goes straight to Final Tashahhud without 1st Tashahhud', () {
      final fajr = PrayerSpec.byId(PrayerPresetId.fajr);
      var state = PrayerSessionState.initial(fajr);

      state = state.recordSujud(source: SujudTriggerSource.sensorFusion);
      state = state.recordSujud(source: SujudTriggerSource.sensorFusion);
      expect(state.rakatsRemaining, 1);
      expect(state.isSittingFirstTashahhud, isFalse);

      state = state.recordSujud(source: SujudTriggerSource.sensorFusion);
      state = state.recordSujud(source: SujudTriggerSource.sensorFusion);
      expect(state.isComplete, isTrue);
      expect(state.rakatsRemaining, 0);
    });
  });

  group('SensorFusionDetector (Proximity + Light + CameraX/Camera2)', () {
    const config = SensorConfig();

    RawSensorSample makeSample({
      required int t,
      required bool near,
      required double lux,
      required double luma,
      required double darkRatio,
    }) {
      return RawSensorSample(
        timestampMs: t,
        hasProximity: true,
        proximityEnabled: true,
        proximityNear: near,
        hasLight: true,
        lightEnabled: true,
        ambientLux: lux,
        hasCamera: true,
        cameraEnabled: true,
        cameraLuma: luma,
        cameraDarkRatio: darkRatio,
        cameraBackend: 'camerax',
      );
    }

    test('detects chest-over-mat Sujud via Light + CameraX even when Proximity is FAR, while rejecting Ruku & brief hand pass', () {
      final detector = SensorFusionDetector();

      // 1. Standing in Qiyam (establishes open-mat room baseline: 200 lux, 150 luma)
      var res = detector.processSample(
        makeSample(t: 0, near: false, lux: 200, luma: 150, darkRatio: 0.05),
        config,
      );
      expect(res.triggeredSujud, isFalse);

      // 2. Bowing in Ruku (~90 cm high: mild 20% dip -> must NOT trigger even if held 2s)
      detector.processSample(
        makeSample(t: 500, near: false, lux: 160, luma: 125, darkRatio: 0.22),
        config,
      );
      res = detector.processSample(
        makeSample(t: 2200, near: false, lux: 158, luma: 122, darkRatio: 0.24),
        config,
      );
      expect(res.triggeredSujud, isFalse);

      // 3. Brief hand pass (< 600 ms hold) -> must NOT trigger
      detector.processSample(
        makeSample(t: 3000, near: true, lux: 15, luma: 20, darkRatio: 0.90),
        config,
      );
      res = detector.processSample(
        makeSample(t: 3350, near: false, lux: 200, luma: 150, darkRatio: 0.05),
        config,
      );
      expect(res.triggeredSujud, isFalse);

      // 4. Sujud 1: Chest arches 15 cm over center of mat (Proximity FAR, Light & CameraX deep canopy shadow for >= 600 ms)
      detector.processSample(
        makeSample(t: 4000, near: false, lux: 22, luma: 28, darkRatio: 0.86),
        config,
      );
      res = detector.processSample(
        makeSample(t: 4650, near: false, lux: 20, luma: 25, darkRatio: 0.88),
        config,
      );
      expect(res.triggeredSujud, isTrue);
      expect(res.triggerSource, SujudTriggerSource.lightAndCamera);

      // Staying in Sujud 1 for 4 seconds must NOT double-trigger
      res = detector.processSample(
        makeSample(t: 8500, near: false, lux: 18, luma: 24, darkRatio: 0.90),
        config,
      );
      expect(res.triggeredSujud, isFalse);

      // 5. Sitting up in Jalsa between Sujuds (>= 350 ms uncovered) clears latch
      detector.processSample(
        makeSample(t: 9000, near: false, lux: 195, luma: 148, darkRatio: 0.06),
        config,
      );
      res = detector.processSample(
        makeSample(t: 9450, near: false, lux: 198, luma: 149, darkRatio: 0.06),
        config,
      );
      expect(res.isOccludedInSujud, isFalse);

      // 6. Sujud 2: Proximity + Light + CameraX all active -> triggers 2nd Sujud
      detector.processSample(
        makeSample(t: 10000, near: true, lux: 12, luma: 18, darkRatio: 0.94),
        config,
      );
      res = detector.processSample(
        makeSample(t: 10650, near: true, lux: 10, luma: 16, darkRatio: 0.95),
        config,
      );
      expect(res.triggeredSujud, isTrue);
      expect(res.triggerSource, SujudTriggerSource.sensorFusion);
    });

    test('does NOT count false Sujud in 3-Rakat or 4-Rakat Salah when standing up after sitting in 1st Tashahhud', () {
      for (final preset in [PrayerPresetId.maghrib, PrayerPresetId.dhuhr]) {
        final detector = SensorFusionDetector();
        var session = PrayerSessionState.initial(PrayerSpec.byId(preset));

        // Establish standing Qiyam baseline (standing body casts partial room shadow: 120 lux, 115 luma)
        detector.processSample(
          makeSample(t: 0, near: false, lux: 120, luma: 115, darkRatio: 0.08),
          config,
          postureHint: session.postureHint,
        );

        // Complete Rakats 1 & 2 (4 Sujuds)
        int t = 1000;
        for (int s = 0; s < 4; s++) {
          detector.processSample(
            makeSample(t: t, near: true, lux: 12, luma: 18, darkRatio: 0.92),
            config,
            postureHint: session.postureHint,
          );
          final trig = detector.processSample(
            makeSample(t: t + 700, near: true, lux: 10, luma: 16, darkRatio: 0.94),
            config,
            postureHint: session.postureHint,
          );
          expect(trig.triggeredSujud, isTrue);
          session = session.recordSujud(source: SujudTriggerSource.sensorFusion);

          // Rise from Sujud
          detector.processSample(
            makeSample(t: t + 1200, near: false, lux: 130, luma: 120, darkRatio: 0.07),
            config,
            postureHint: session.postureHint,
          );
          detector.processSample(
            makeSample(t: t + 1700, near: false, lux: 130, luma: 120, darkRatio: 0.07),
            config,
            postureHint: session.postureHint,
          );
          t += 3500;
        }

        expect(session.completedRakats, 2);
        expect(session.postureHint, SalahPostureHint.sitFirstTashahhud);

        // Sit in 1st Tashahhud for 28 seconds under bright unshadowed ceiling light (260 lux, 195 luma)
        for (int sitStep = 0; sitStep < 28; sitStep++) {
          final res = detector.processSample(
            makeSample(
              t: t + (sitStep * 1000),
              near: false,
              lux: 260,
              luma: 195,
              darkRatio: 0.03,
            ),
            config,
            postureHint: session.postureHint,
          );
          expect(res.triggeredSujud, isFalse);
        }
        t += 28000;

        // Stand up for Rakat 3: forward lean / garment sweep covers sensors for 1.6s, then clears to standing Qiyam
        detector.processSample(
          makeSample(t: t, near: true, lux: 18, luma: 24, darkRatio: 0.85),
          config,
          postureHint: session.postureHint,
        );
        var standRes = detector.processSample(
          makeSample(t: t + 1600, near: true, lux: 20, luma: 26, darkRatio: 0.84),
          config,
          postureHint: session.postureHint,
        );
        expect(standRes.triggeredSujud, isFalse);

        // Upright in Qiyam (standing body shadow: 90 lux, 95 luma, ceiling still visible darkRatio 0.22) for 12s
        for (int qStep = 0; qStep < 12; qStep++) {
          standRes = detector.processSample(
            makeSample(
              t: t + 2000 + (qStep * 1000),
              near: false,
              lux: 90,
              luma: 95,
              darkRatio: 0.22,
            ),
            config,
            postureHint: session.postureHint,
          );
          expect(standRes.triggeredSujud, isFalse);
        }
        t += 15000;

        // Actual Rakat 3 Sujud #1 -> must count properly!
        detector.processSample(
          makeSample(t: t, near: false, lux: 16, luma: 22, darkRatio: 0.89),
          config,
          postureHint: session.postureHint,
        );
        final realSujud = detector.processSample(
          makeSample(t: t + 700, near: false, lux: 15, luma: 20, darkRatio: 0.91),
          config,
          postureHint: session.postureHint,
        );
        expect(realSujud.triggeredSujud, isTrue);
      }
    });
  });

  testWidgets('Full UI countdown flow from Home setup to Active Prayer mat view',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1100);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    SharedPreferences.setMockInitialValues({});
    final bridge = SalahSensorBridge();
    final wakelock = _NoOpWakelock();
    final haptics = _RecordingHaptics();
    final viewModel = AppViewModel(
      sensorBridge: bridge,
      wakelockService: wakelock,
      hapticService: haptics,
    );

    await tester.pumpWidget(SalahCounterApp(viewModel: viewModel));
    await tester.pumpAndSettle();

    // Verify fresh install defaults to Bangla out-of-the-box
    expect(viewModel.language, AppLanguage.bangla);
    expect(find.text('Rafiqun'), findsOneWidget);
    expect(find.text('দৈনিক ৫ ওয়াক্ত ফরজ ট্র্যাকার'), findsOneWidget);
    expect(find.byKey(const Key('home_app_version_badge')), findsOneWidget);
    expect(find.byKey(const Key('home_app_version_footer')), findsOneWidget);
    expect(find.byKey(const Key('turn_light_on_warning_card')), findsOneWidget);
    expect(find.byKey(const Key('prayer_mat_real_feet_image')), findsOneWidget);
    // Settings moved out of HomeScreen into dedicated SettingsScreen
    expect(find.text('৩-সেন্সর ফিউশন ইঞ্জিন'), findsNothing);

    // Open Settings screen (starts in Bangla), then test switching to English
    await tester.tap(find.byKey(const Key('open_settings_button')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('settings_screen')), findsOneWidget);
    expect(find.text('সেটিংস'), findsOneWidget);
    expect(find.text('৩-সেন্সর ফিউশন ইঞ্জিন'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(viewModel.language, AppLanguage.english);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('3-Sensor Fusion Engine'), findsOneWidget);
    await tester.tap(find.byKey(const Key('close_settings_button')));
    await tester.pumpAndSettle();
    expect(find.text('Daily 5 Fard Tracker'), findsOneWidget);

    // Open dedicated Islamic Ruling & Shariah Guidelines page and verify references
    final rulingCardFinder = find.byKey(const Key('open_islamic_ruling_card'));
    await tester.ensureVisible(rulingCardFinder);
    await tester.tap(rulingCardFinder);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('islamic_ruling_screen')), findsOneWidget);
    expect(
      find.textContaining('Permissible (Jā’iz) with Shariah Conditions'),
      findsOneWidget,
    );
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.textContaining('Surah Al-Mu’minūn'), findsOneWidget);
    await tester.tap(find.byKey(const Key('close_islamic_ruling_button')));
    await tester.pumpAndSettle();

    // Select Fajr (2 Rakat / 4 Sujud)
    await tester.ensureVisible(find.text('Fajr').last);
    await tester.tap(find.text('Fajr').last);
    await tester.pumpAndSettle();

    expect(
      find.text('Start Fajr (2 Rakat • 4 Sujud)'),
      findsOneWidget,
    );

    // Start prayer session
    await tester.tap(find.byKey(const Key('start_prayer_button')));
    await tester.pumpAndSettle();
    expect(wakelock.lastEnabled, isTrue);

    expect(find.byKey(const Key('active_light_warning_note')), findsOneWidget);
    expect(find.text('RAKAT REMAINING'), findsOneWidget);
    final rakatTextFinder = find.byKey(const Key('rakats_remaining_value'));
    final sujudInRakatFinder =
        find.byKey(const Key('sujud_in_rakat_remaining_value'));
    final totalSujudFinder =
        find.byKey(const Key('total_sujud_remaining_value'));
    final sujudInRakatBarFinder =
        find.byKey(const Key('sujud_in_rakat_progress_bar'));
    final totalSujudBarFinder =
        find.byKey(const Key('total_sujud_progress_bar'));
    final ekamotBtnFinder = find.byKey(const Key('show_ekamot_text_button'));
    final ringPaintFinder =
        find.byKey(const Key('rakat_countdown_custom_paint'));

    expect(rakatTextFinder, findsOneWidget);
    expect(sujudInRakatFinder, findsOneWidget);
    expect(totalSujudFinder, findsOneWidget);
    expect(sujudInRakatBarFinder, findsOneWidget);
    expect(totalSujudBarFinder, findsOneWidget);

    // Verify always-visible progress bars use distinct colors
    final sujudInRakatBar =
        tester.widget<LinearProgressIndicator>(sujudInRakatBarFinder);
    final totalSujudBar =
        tester.widget<LinearProgressIndicator>(totalSujudBarFinder);
    expect(sujudInRakatBar.value, 1.0);
    expect(totalSujudBar.value, 1.0);
    expect(
      (sujudInRakatBar.valueColor as AlwaysStoppedAnimation<Color>).value,
      isNot(
        equals((totalSujudBar.valueColor as AlwaysStoppedAnimation<Color>).value),
      ),
    );

    // Verify Rakat Remaining inner Sujud ring starts at 1.0 (4/4 Total Sujud)
    final initialPainter = tester
        .widget<CustomPaint>(ringPaintFinder)
        .painter! as RakatCountdownRingPainter;
    expect(initialPainter.totalSujudRatio, 1.0);

    // Verify Rakat Remaining sits directly under Sujud in Rakat & Total Sujud (above Ekamot card)
    final sujudCardsTopY = tester.getTopLeft(sujudInRakatFinder).dy;
    final rakatDialTextY = tester.getTopLeft(rakatTextFinder).dy;
    final ekamotCardTopY = tester.getTopLeft(ekamotBtnFinder).dy;
    expect(sujudCardsTopY, lessThan(rakatDialTextY));
    expect(rakatDialTextY, lessThan(ekamotCardTopY));

    final rakatFontSize = tester.widget<Text>(rakatTextFinder).style!.fontSize!;
    final sujudInRakatFontSize =
        tester.widget<Text>(sujudInRakatFinder).style!.fontSize!;
    final totalSujudFontSize =
        tester.widget<Text>(totalSujudFinder).style!.fontSize!;
    expect(rakatFontSize, equals(88.0));
    expect(sujudInRakatFontSize, equals(rakatFontSize));
    expect(totalSujudFontSize, equals(rakatFontSize));

    // Open Ekamot text popup dialog, scroll to Qad qamatis-Salah, & close without triggering tap-fallback Sujud
    expect(ekamotBtnFinder, findsOneWidget);
    await tester.ensureVisible(ekamotBtnFinder);
    await tester.tap(ekamotBtnFinder);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('ekamot_text_dialog')), findsOneWidget);
    await tester.drag(find.byType(ListView).last, const Offset(0, -360));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('قَدْ قَامَتِ الصَّلَاةُ'),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const Key('close_ekamot_dialog_button')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('ekamot_text_dialog')), findsNothing);
    expect(tester.widget<Text>(totalSujudFinder).data, '4');
    expect(
      tester
          .widget<Text>(find.byKey(const Key('rakats_remaining_value')))
          .data,
      '2',
    );
    expect(
      tester
          .widget<Text>(find.byKey(const Key('total_sujud_remaining_value')))
          .data,
      '4',
    );

    // Feed simulated 3-sensor Sujud 1 & Sujud 2 through bridge
    bridge.emitSimulatedSample(
      const RawSensorSample(
        timestampMs: 1000,
        hasProximity: true,
        proximityEnabled: true,
        proximityNear: false,
        hasLight: true,
        lightEnabled: true,
        ambientLux: 200,
        hasCamera: true,
        cameraEnabled: true,
        cameraLuma: 160,
        cameraDarkRatio: 0.05,
        cameraBackend: 'camerax',
      ),
    );
    bridge.emitSimulatedSample(
      const RawSensorSample(
        timestampMs: 2000,
        hasProximity: true,
        proximityEnabled: true,
        proximityNear: true,
        hasLight: true,
        lightEnabled: true,
        ambientLux: 15,
        hasCamera: true,
        cameraEnabled: true,
        cameraLuma: 22,
        cameraDarkRatio: 0.90,
        cameraBackend: 'camerax',
      ),
    );
    bridge.emitSimulatedSample(
      const RawSensorSample(
        timestampMs: 2700,
        hasProximity: true,
        proximityEnabled: true,
        proximityNear: true,
        hasLight: true,
        lightEnabled: true,
        ambientLux: 14,
        hasCamera: true,
        cameraEnabled: true,
        cameraLuma: 20,
        cameraDarkRatio: 0.92,
        cameraBackend: 'camerax',
      ),
    );
    await tester.pumpAndSettle();

    // 1st Sujud counted -> 3 Total Sujud remaining (inner ring at 3/4 = 0.75, NOT 0.50!), 1 Sujud left in Rakat 1
    final afterFirstSujudPainter = tester
        .widget<CustomPaint>(ringPaintFinder)
        .painter! as RakatCountdownRingPainter;
    expect(afterFirstSujudPainter.totalSujudRatio, 0.75);
    expect(
      tester
          .widget<Text>(find.byKey(const Key('total_sujud_remaining_value')))
          .data,
      '3',
    );
    expect(
      tester
          .widget<Text>(
            find.byKey(const Key('sujud_in_rakat_remaining_value')),
          )
          .data,
      '1',
    );

    // Complete 2nd Sujud via manual +1 button -> Rakat remaining counts down to 1!
    await tester.tap(find.text('+1 Sujud'));
    await tester.pump();

    expect(
      tester
          .widget<Text>(find.byKey(const Key('rakats_remaining_value')))
          .data,
      '1',
    );
    expect(
      tester
          .widget<Text>(find.byKey(const Key('total_sujud_remaining_value')))
          .data,
      '2',
    );
    expect(haptics.sujudPulses, 1);
    expect(haptics.rakatPulses, 1);

    // Finish remaining 2 Sujuds to log Fajr completion
    await tester.tap(find.text('+1 Sujud'));
    await tester.pump();
    await tester.tap(find.text('+1 Sujud'));
    await tester.pumpAndSettle();

    expect(viewModel.history.history.length, 1);
    final fajrLogId = viewModel.history.history.first.id;

    // Return to HomeScreen, open Log sheet, and delete the individual Fajr log entry
    await tester.tap(find.text('Finish'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Log'));
    await tester.pumpAndSettle();
    expect(find.text('Completed Prayers Log'), findsOneWidget);
    expect(find.byKey(Key('delete_log_$fajrLogId')), findsOneWidget);

    await tester.tap(find.byKey(Key('delete_log_$fajrLogId')));
    await tester.pumpAndSettle();
    expect(viewModel.history.history, isEmpty);
    expect(
      find.textContaining('No completed prayers recorded yet.'),
      findsOneWidget,
    );

    viewModel.dispose();
  });
}
