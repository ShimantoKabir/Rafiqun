import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../view_models/active_prayer_view_model.dart';
import '../view_models/settings_view_model.dart';
import '../widgets/active_prayer/active_prayer_bottom_dock.dart';
import '../widgets/active_prayer/active_prayer_top_bar.dart';
import '../widgets/active_prayer/ekamot_text_dialog.dart';
import '../widgets/active_prayer/ekamot_trigger_card.dart';
import '../widgets/active_prayer/posture_guidance_banner.dart';
import '../widgets/active_prayer/rakat_countdown_dial.dart';
import '../widgets/active_prayer/sujud_overview_row.dart';

class ActivePrayerScreen extends StatelessWidget {
  const ActivePrayerScreen({
    super.key,
    required this.activePrayerViewModel,
    required this.settingsViewModel,
  });

  final ActivePrayerViewModel activePrayerViewModel;
  final SettingsViewModel settingsViewModel;

  void _showEkamotPopup(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => ListenableBuilder(
        listenable: settingsViewModel,
        builder: (_, _) => EkamotTextDialog(strings: settingsViewModel.strings),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([activePrayerViewModel, settingsViewModel]),
      builder: (context, _) {
        final session = activePrayerViewModel.session;
        final config = settingsViewModel.config;
        final telemetry = activePrayerViewModel.telemetry;
        final sample = activePrayerViewModel.latestSample;
        final s = settingsViewModel.strings;
        final lowGlare = config.lowGlareMode;

        final screenHeight = MediaQuery.sizeOf(context).height;
        final compactScreen = screenHeight < 700;
        final counterFontSize = compactScreen
            ? 64.0
            : (screenHeight < 790 ? 78.0 : 88.0);
        final dialSize = compactScreen
            ? 192.0
            : (screenHeight < 790 ? 216.0 : 234.0);

        final bgColor =
            lowGlare ? SalahPalette.pitchBlack : SalahPalette.obsidian;
        final isFirstTashahhud = session.isSittingFirstTashahhud;
        final isComplete = session.isComplete;

        final Color accentColor = isComplete
            ? SalahPalette.emeraldBright
            : isFirstTashahhud
                ? SalahPalette.goldSoft
                : SalahPalette.tealGlow;

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) async {
            if (!didPop) {
              await activePrayerViewModel.stopPrayerSession();
            }
          },
          child: Scaffold(
            backgroundColor: bgColor,
            body: Stack(
              children: [
                Positioned(
                  top: -120,
                  left: 0,
                  right: 0,
                  child: IgnorePointer(
                    child: Center(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 350),
                        width: 320,
                        height: 320,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              accentColor.withValues(
                                alpha: telemetry.isOccludedInSujud ? 0.24 : 0.12,
                              ),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SafeArea(
                  child: Column(
                    children: [
                      ActivePrayerTopBar(
                        session: session,
                        config: config,
                        capabilities: settingsViewModel.capabilities,
                        sample: sample,
                        telemetry: telemetry,
                        strings: s,
                        accentColor: accentColor,
                        isCalibrating: activePrayerViewModel.isCalibrating,
                        isLowAmbientLight:
                            activePrayerViewModel.isLowAmbientLight,
                        showRoomLightWarning:
                            activePrayerViewModel.shouldShowRoomLightWarning,
                        onExit: activePrayerViewModel.stopPrayerSession,
                        onCalibrate:
                            activePrayerViewModel.recalibrateMatSensors,
                      ),
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            return SingleChildScrollView(
                              physics: const ClampingScrollPhysics(),
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                  minHeight: constraints.maxHeight,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 4,
                                  ),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      SujudOverviewRow(
                                        session: session,
                                        strings: s,
                                        sujudInRakatRatio: activePrayerViewModel
                                            .sujudInRakatRatio,
                                        totalSujudRatio:
                                            activePrayerViewModel.totalSujudRatio,
                                        counterFontSize: counterFontSize,
                                        lowGlare: lowGlare,
                                        compactScreen: compactScreen,
                                      ),
                                      const SizedBox(height: 8),
                                      RakatCountdownDial(
                                        session: session,
                                        strings: s,
                                        remainingRakatRatio:
                                            activePrayerViewModel
                                                .remainingRakatRatio,
                                        totalSujudRatio:
                                            activePrayerViewModel.totalSujudRatio,
                                        holdProgress: telemetry.holdProgress,
                                        isInSujud: telemetry.isOccludedInSujud,
                                        accentColor: accentColor,
                                        dialSize: dialSize,
                                        counterFontSize: counterFontSize,
                                        lowGlare: lowGlare,
                                        compactScreen: compactScreen,
                                        tapFallbackEnabled:
                                            config.tapFallbackEnabled,
                                        onTapFallback: activePrayerViewModel
                                            .handleScreenTapFallback,
                                      ),
                                      const SizedBox(height: 8),
                                      PostureGuidanceBanner(
                                        session: session,
                                        strings: s,
                                        accentColor: accentColor,
                                      ),
                                      const SizedBox(height: 6),
                                      EkamotTriggerCard(
                                        strings: s,
                                        onTap: () => _showEkamotPopup(context),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      ActivePrayerBottomDock(
                        session: session,
                        strings: s,
                        showSimButton:
                            !settingsViewModel.capabilities.isNativeSupported,
                        onUndo: activePrayerViewModel.undoSujud,
                        onManualIncrement:
                            activePrayerViewModel.incrementManualSujud,
                        onSimulate:
                            activePrayerViewModel.simulateSujudCanopyCycle,
                        onFinish: activePrayerViewModel.stopPrayerSession,
                        onReset: activePrayerViewModel.resetCurrentSession,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
