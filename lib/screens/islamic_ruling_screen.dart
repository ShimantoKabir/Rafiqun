import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../view_models/islamic_ruling_view_model.dart';
import '../view_models/settings_view_model.dart';
import '../widgets/islamic_ruling/ruling_condition_card.dart';
import '../widgets/islamic_ruling/ruling_reference_card.dart';
import '../widgets/islamic_ruling/ruling_verdict_card.dart';

class IslamicRulingScreen extends StatelessWidget {
  const IslamicRulingScreen({
    super.key,
    required this.settingsViewModel,
  });

  final SettingsViewModel settingsViewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settingsViewModel,
      builder: (context, _) {
        final vm = IslamicRulingViewModel(settingsViewModel.language);

        return Scaffold(
          key: const Key('islamic_ruling_screen'),
          backgroundColor: SalahPalette.obsidian,
          appBar: AppBar(
            backgroundColor: SalahPalette.obsidian,
            surfaceTintColor: Colors.transparent,
            leading: IconButton(
              key: const Key('close_islamic_ruling_button'),
              icon: const Icon(Icons.arrow_back_rounded),
              color: SalahPalette.textPrimary,
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: Text(
              vm.pageTitle,
              style: const TextStyle(
                color: SalahPalette.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: TextButton(
                  onPressed: settingsViewModel.toggleLanguage,
                  style: TextButton.styleFrom(
                    foregroundColor: SalahPalette.emeraldBright,
                    backgroundColor: SalahPalette.surfaceElevated,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: const BorderSide(color: SalahPalette.borderSubtle),
                    ),
                  ),
                  child: Text(
                    vm.toggleLanguageButtonLabel,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
              children: [
                RulingVerdictCard(
                  badgeText: vm.verdictBadge,
                  summaryText: vm.verdictSummary,
                ),
                const SizedBox(height: 20),
                Text(
                  vm.conditionsHeading,
                  style: const TextStyle(
                    color: SalahPalette.goldSoft,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                ...vm.conditions.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: RulingConditionCard(item: item),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  vm.referencesHeading,
                  style: const TextStyle(
                    color: SalahPalette.emeraldBright,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                ...vm.references.map(
                  (ref) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: RulingReferenceCard(reference: ref),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: SalahPalette.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: SalahPalette.borderSubtle),
                  ),
                  child: Text(
                    vm.disclaimer,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: SalahPalette.textMuted,
                      fontSize: 11.5,
                      height: 1.4,
                    ),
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
