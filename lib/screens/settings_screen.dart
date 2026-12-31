import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../view_models/settings_view_model.dart';
import '../widgets/common/islamic_ruling_nav_card.dart';
import '../widgets/common/prayer_recitations_nav_card.dart';
import '../widgets/settings/controls_display_settings_card.dart';
import '../widgets/settings/language_settings_card.dart';
import '../widgets/settings/sensor_engine_settings_card.dart';
import 'islamic_ruling_screen.dart';
import 'prayer_recitations_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.settingsViewModel,
    required this.isPrayerActive,
    this.scrollToSensorSection = false,
  });

  final SettingsViewModel settingsViewModel;
  final bool isPrayerActive;
  final bool scrollToSensorSection;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _sensorCardKey = GlobalKey();
  final GlobalKey _sensitivitySectionKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    if (widget.scrollToSensorSection) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final onlySensitivityMissing =
            !widget.settingsViewModel.needsAnySensorPermission &&
                widget.settingsViewModel.needsHighSensitivity;
        final targetContext = (onlySensitivityMissing
                ? _sensitivitySectionKey.currentContext
                : _sensorCardKey.currentContext) ??
            _sensorCardKey.currentContext;
        if (targetContext != null) {
          Scrollable.ensureVisible(
            targetContext,
            duration: const Duration(milliseconds: 380),
            curve: Curves.easeOutCubic,
            alignment: 0.04,
          );
        }
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settingsViewModel = widget.settingsViewModel;
    final isPrayerActive = widget.isPrayerActive;

    return ListenableBuilder(
      listenable: settingsViewModel,
      builder: (context, _) {
        final s = settingsViewModel.strings;
        final config = settingsViewModel.config;
        final caps = settingsViewModel.capabilities;

        return Scaffold(
          key: const Key('settings_screen'),
          backgroundColor: SalahPalette.obsidian,
          appBar: AppBar(
            backgroundColor: SalahPalette.obsidian,
            surfaceTintColor: Colors.transparent,
            leading: IconButton(
              key: const Key('close_settings_button'),
              icon: const Icon(Icons.arrow_back_rounded),
              color: SalahPalette.textPrimary,
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: Text(
              s.settingsTitle,
              style: const TextStyle(
                color: SalahPalette.textPrimary,
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              key: const Key('settings_scroll_view'),
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LanguageSettingsCard(
                    language: settingsViewModel.language,
                    strings: s,
                    onLanguageChanged: settingsViewModel.setLanguage,
                  ),
                  const SizedBox(height: 16),
                  SensorEngineSettingsCard(
                    key: _sensorCardKey,
                    sensitivitySectionKey: _sensitivitySectionKey,
                    highlighted: widget.scrollToSensorSection &&
                        settingsViewModel.showHomeSensorSetupBanner,
                    config: config,
                    capabilities: caps,
                    strings: s,
                    onConfigChanged: (updated) =>
                        settingsViewModel.updateConfig(
                      updated,
                      isPrayerActive: isPrayerActive,
                    ),
                    onRequestCameraPermission: () =>
                        settingsViewModel.requestCameraPermission(
                      isPrayerActive: isPrayerActive,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ControlsDisplaySettingsCard(
                    config: config,
                    strings: s,
                    onConfigChanged: (updated) =>
                        settingsViewModel.updateConfig(
                      updated,
                      isPrayerActive: isPrayerActive,
                    ),
                  ),
                  const SizedBox(height: 16),
                  PrayerRecitationsNavCard(
                    title: s.prayerRecitationsCardTitle,
                    subtitle: s.prayerRecitationsCardSubtitle,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => PrayerRecitationsScreen(
                          settingsViewModel: settingsViewModel,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  IslamicRulingNavCard(
                    title: s.islamicRulingCardTitle,
                    subtitle: s.islamicRulingCardSubtitle,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => IslamicRulingScreen(
                          settingsViewModel: settingsViewModel,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Text(
                      settingsViewModel.appVersionFull,
                      style: const TextStyle(
                        color: SalahPalette.textMuted,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
