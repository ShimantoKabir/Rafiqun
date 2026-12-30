import 'package:material_ui/material_ui.dart';
import '../../theme/app_theme.dart';

class StartPrayerBottomBar extends StatelessWidget {
  const StartPrayerBottomBar({
    super.key,
    required this.label,
    required this.onStart,
  });

  final String label;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 14),
        decoration: BoxDecoration(
          color: SalahPalette.obsidian.withValues(alpha: 0.94),
          border: const Border(
            top: BorderSide(color: SalahPalette.borderSubtle),
          ),
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: SalahPalette.emerald.withValues(alpha: 0.32),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: FilledButton.icon(
            key: const Key('start_prayer_button'),
            onPressed: onStart,
            icon: const Icon(Icons.play_arrow_rounded, size: 24),
            label: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 15.5,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.1,
              ),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: SalahPalette.emerald,
              foregroundColor: const Color(0xFF022C22),
              minimumSize: const Size.fromHeight(56),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
