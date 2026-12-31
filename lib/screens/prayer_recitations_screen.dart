import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../view_models/prayer_recitations_view_model.dart';
import '../view_models/settings_view_model.dart';
import '../widgets/recitations/prayer_recitation_card.dart';
import '../widgets/recitations/recitation_category_filter_bar.dart';

class PrayerRecitationsScreen extends StatefulWidget {
  const PrayerRecitationsScreen({
    super.key,
    required this.settingsViewModel,
  });

  final SettingsViewModel settingsViewModel;

  @override
  State<PrayerRecitationsScreen> createState() =>
      _PrayerRecitationsScreenState();
}

class _PrayerRecitationsScreenState extends State<PrayerRecitationsScreen> {
  late final PrayerRecitationsViewModel _recitationsViewModel;

  @override
  void initState() {
    super.initState();
    _recitationsViewModel = PrayerRecitationsViewModel();
  }

  @override
  void dispose() {
    _recitationsViewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settingsVM = widget.settingsViewModel;

    return ListenableBuilder(
      listenable: Listenable.merge([settingsVM, _recitationsViewModel]),
      builder: (context, _) {
        final lang = settingsVM.language;
        final items = _recitationsViewModel.filteredItems;

        return Scaffold(
          key: const Key('prayer_recitations_screen'),
          backgroundColor: SalahPalette.obsidian,
          appBar: AppBar(
            backgroundColor: SalahPalette.obsidian,
            surfaceTintColor: Colors.transparent,
            leading: IconButton(
              key: const Key('close_prayer_recitations_button'),
              icon: const Icon(Icons.arrow_back_rounded),
              color: SalahPalette.textPrimary,
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: Text(
              _recitationsViewModel.pageTitle(lang),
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
                  onPressed: settingsVM.toggleLanguage,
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
                    _recitationsViewModel.toggleLanguageLabel(lang),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 6, 20, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _recitationsViewModel.pageSubtitle(lang),
                        style: const TextStyle(
                          color: SalahPalette.textSecondary,
                          fontSize: 12.5,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 10),
                      RecitationCategoryFilterBar(
                        viewModel: _recitationsViewModel,
                        language: lang,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    key: ValueKey(_recitationsViewModel.selectedFilter),
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) => PrayerRecitationCard(
                      item: items[index],
                      index: index,
                      language: lang,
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
