import 'package:material_ui/material_ui.dart';

import '../../models/prayer_models.dart';
import '../../models/prayer_recitation_models.dart';
import '../../theme/app_theme.dart';
import '../../view_models/prayer_recitations_view_model.dart';

class RecitationCategoryFilterBar extends StatelessWidget {
  const RecitationCategoryFilterBar({
    super.key,
    required this.viewModel,
    required this.language,
  });

  final PrayerRecitationsViewModel viewModel;
  final AppLanguage language;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: RecitationFilter.values.map((filter) {
        final isSelected = viewModel.selectedFilter == filter;
        return ChoiceChip(
          key: Key('recitation_filter_${filter.name}'),
          label: Text(viewModel.filterLabel(filter, language)),
          selected: isSelected,
          showCheckmark: false,
          onSelected: (_) => viewModel.setFilter(filter),
          selectedColor: const Color(0xFF065F46),
          backgroundColor: SalahPalette.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : SalahPalette.textSecondary,
            fontWeight: FontWeight.w700,
            fontSize: 12.5,
          ),
          side: BorderSide(
            color: isSelected
                ? SalahPalette.emeraldBright
                : SalahPalette.borderSubtle,
          ),
        );
      }).toList(),
    );
  }
}
