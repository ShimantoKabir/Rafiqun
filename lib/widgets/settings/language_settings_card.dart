import 'package:material_ui/material_ui.dart';
import '../../l10n/app_strings.dart';
import '../../models/prayer_models.dart';
import '../../theme/app_theme.dart';

class LanguageSettingsCard extends StatelessWidget {
  const LanguageSettingsCard({
    super.key,
    required this.language,
    required this.strings,
    required this.onLanguageChanged,
  });

  final AppLanguage language;
  final AppStrings strings;
  final ValueChanged<AppLanguage> onLanguageChanged;

  @override
  Widget build(BuildContext context) {
    return ModernGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: SalahPalette.emerald.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.translate_rounded,
                  color: SalahPalette.emeraldBright,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      strings.languageSectionTitle,
                      style: const TextStyle(
                        color: SalahPalette.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      strings.languageSectionSubtitle,
                      style: const TextStyle(
                        color: SalahPalette.textSecondary,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<AppLanguage>(
              key: const Key('language_segmented_button'),
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(
                  value: AppLanguage.bangla,
                  label: Text('বাংলা', maxLines: 1, softWrap: false),
                ),
                ButtonSegment(
                  value: AppLanguage.english,
                  label: Text('English', maxLines: 1, softWrap: false),
                ),
              ],
              selected: {language},
              onSelectionChanged: (selection) =>
                  onLanguageChanged(selection.first),
            ),
          ),
        ],
      ),
    );
  }
}
