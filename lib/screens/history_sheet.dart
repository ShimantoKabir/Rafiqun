import 'package:material_ui/material_ui.dart';
import '../view_models/history_view_model.dart';
import '../view_models/settings_view_model.dart';
import '../widgets/history/history_record_tile.dart';

class PrayerHistorySheet extends StatelessWidget {
  const PrayerHistorySheet({
    super.key,
    required this.historyViewModel,
    required this.settingsViewModel,
  });

  final HistoryViewModel historyViewModel;
  final SettingsViewModel settingsViewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([historyViewModel, settingsViewModel]),
      builder: (context, _) {
        final history = historyViewModel.history;
        final strings = settingsViewModel.strings;
        final versionLabel = settingsViewModel.appVersionFull;

        return Material(
          color: const Color(0xFF0A1612),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFF334155),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            strings.historySheetTitle,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              versionLabel,
                              style: const TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (history.isNotEmpty)
                        TextButton.icon(
                          onPressed: () {
                            historyViewModel.clearHistory();
                            Navigator.of(context).pop();
                          },
                          icon: const Icon(
                            Icons.delete_sweep_outlined,
                            size: 18,
                          ),
                          label: Text(strings.clearAllButton),
                          style: TextButton.styleFrom(
                            foregroundColor: const Color(0xFFF87171),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (history.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      child: Center(
                        child: Text(
                          strings.emptyHistoryText,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 14,
                          ),
                        ),
                      ),
                    )
                  else
                    Flexible(
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: history.length,
                        separatorBuilder: (_, _) => const Divider(
                          color: Color(0xFF163028),
                          height: 1,
                        ),
                        itemBuilder: (context, index) {
                          final item = history[index];
                          return HistoryRecordTile(
                            item: item,
                            strings: strings,
                            onDelete: () =>
                                historyViewModel.deleteHistoryRecord(item.id),
                          );
                        },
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
