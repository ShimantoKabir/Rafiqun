import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../view_models/app_view_model.dart';
import '../widgets/common/islamic_ruling_nav_card.dart';
import '../widgets/common/prayer_recitations_nav_card.dart';
import '../widgets/common/room_light_warning_card.dart';
import '../widgets/home/daily_five_tracker_card.dart';
import '../widgets/home/home_top_header.dart';
import '../widgets/home/prayer_mat_placement_card.dart';
import '../widgets/home/prayer_selector_section.dart';
import '../widgets/home/sensor_permission_banner.dart';
import '../widgets/home/start_prayer_bottom_bar.dart';
import 'history_sheet.dart';
import 'islamic_ruling_screen.dart';
import 'prayer_recitations_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.appViewModel,
  });

  final AppViewModel appViewModel;

  void _openHistorySheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => PrayerHistorySheet(
        historyViewModel: appViewModel.history,
        settingsViewModel: appViewModel.settings,
      ),
    );
  }

  Future<void> _openSettingsScreen(
    BuildContext context, {
    bool scrollToSensorSection = false,
  }) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SettingsScreen(
          settingsViewModel: appViewModel.settings,
          isPrayerActive: appViewModel.isPrayerActive,
          scrollToSensorSection: scrollToSensorSection,
        ),
      ),
    );
    await appViewModel.settings.refreshCapabilities();
  }

  void _openPrayerRecitationsScreen(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PrayerRecitationsScreen(
          settingsViewModel: appViewModel.settings,
        ),
      ),
    );
  }

  void _openIslamicRulingScreen(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => IslamicRulingScreen(
          settingsViewModel: appViewModel.settings,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeVM = appViewModel.home;
    final settingsVM = appViewModel.settings;
    final historyVM = appViewModel.history;
    final activePrayerVM = appViewModel.activePrayer;

    return ListenableBuilder(
      listenable: Listenable.merge([
        homeVM,
        settingsVM,
        historyVM,
        activePrayerVM,
      ]),
      builder: (context, _) {
        final selected = homeVM.selectedPrayer;
        final s = settingsVM.strings;
        final completedToday = historyVM.completedTodayFardIds;

        return Scaffold(
          backgroundColor: SalahPalette.obsidian,
          body: Stack(
            children: [
              Positioned(
                top: -110,
                right: -70,
                child: IgnorePointer(
                  child: Container(
                    width: 280,
                    height: 280,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          SalahPalette.emerald.withValues(alpha: 0.20),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SafeArea(
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 14, 20, 116),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            HomeTopHeader(
                              versionShort: settingsVM.appVersionShort,
                              subtitle: s.appSubtitle,
                              logLabel: s.logButton,
                              onOpenHistory: () => _openHistorySheet(context),
                              onOpenSettings: () => _openSettingsScreen(context),
                            ),
                            if (settingsVM.showHomeSensorSetupBanner) ...[
                              const SizedBox(height: 16),
                              SensorPermissionBanner(
                                settingsViewModel: settingsVM,
                                onGoToSettings: () => _openSettingsScreen(
                                  context,
                                  scrollToSensorSection: true,
                                ),
                              ),
                            ],
                            const SizedBox(height: 20),
                            PrayerMatPlacementCard(strings: s),
                            if (activePrayerVM.shouldShowRoomLightWarning) ...[
                              const SizedBox(height: 14),
                              RoomLightWarningCard(
                                title: s.lightWarningTitle,
                                body: s.lightWarningBody,
                              ),
                            ],
                            const SizedBox(height: 20),
                            PrayerSelectorSection(
                              selectedPrayer: selected,
                              customRakats: homeVM.customRakats,
                              completedToday: completedToday,
                              strings: s,
                              onSelectPrayer: homeVM.selectPrayer,
                              onSetCustomRakats: homeVM.setCustomRakats,
                            ),
                            const SizedBox(height: 20),
                            DailyFiveTrackerCard(
                              completedToday: completedToday,
                              strings: s,
                            ),
                            const SizedBox(height: 16),
                            PrayerRecitationsNavCard(
                              key: const Key('open_prayer_recitations_card'),
                              title: s.prayerRecitationsCardTitle,
                              subtitle: s.prayerRecitationsCardSubtitle,
                              onTap: () =>
                                  _openPrayerRecitationsScreen(context),
                            ),
                            const SizedBox(height: 12),
                            IslamicRulingNavCard(
                              key: const Key('open_islamic_ruling_card'),
                              title: s.islamicRulingCardTitle,
                              subtitle: s.islamicRulingCardSubtitle,
                              onTap: () => _openIslamicRulingScreen(context),
                            ),
                            const SizedBox(height: 20),
                            Center(
                              child: Text(
                                settingsVM.appVersionFull,
                                key: const Key('home_app_version_footer'),
                                style: const TextStyle(
                                  color: SalahPalette.textMuted,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: StartPrayerBottomBar(
            label: s.startPrayerLabel(selected),
            onStart: appViewModel.startSelectedPrayer,
          ),
        );
      },
    );
  }
}
