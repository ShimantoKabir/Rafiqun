import 'package:material_ui/material_ui.dart';
import '../../l10n/app_strings.dart';
import '../../models/prayer_models.dart';

class HistoryRecordTile extends StatelessWidget {
  const HistoryRecordTile({
    super.key,
    required this.item,
    required this.strings,
    required this.onDelete,
  });

  final CompletedPrayerRecord item;
  final AppStrings strings;
  final VoidCallback onDelete;

  String _formatDateTime(DateTime dt) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final hour12 = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final amPm = dt.hour >= 12 ? 'PM' : 'AM';
    final min = dt.minute.toString().padLeft(2, '0');
    return '${months[dt.month - 1]} ${dt.day} • $hour12:$min $amPm';
  }

  @override
  Widget build(BuildContext context) {
    final displayName = strings.prayerName(
      item.prayerId,
      fallback: item.prayerName,
    );

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0x1F10B981),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(
          Icons.check_circle_rounded,
          color: Color(0xFF10B981),
          size: 22,
        ),
      ),
      title: Text(
        displayName,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        '${strings.rakatSujudSummary(item.rakats, item.rakats * 2)}  •  ${_formatDateTime(item.completedAt)}',
        style: const TextStyle(
          color: Color(0xFF94A3B8),
          fontSize: 12,
        ),
      ),
      trailing: IconButton(
        key: Key('delete_log_${item.id}'),
        onPressed: onDelete,
        icon: const Icon(
          Icons.delete_outline_rounded,
          color: Color(0xFFF87171),
          size: 20,
        ),
        tooltip: strings.deleteLogTooltip,
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}
