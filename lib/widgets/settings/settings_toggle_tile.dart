import 'package:material_ui/material_ui.dart';
import '../../theme/app_theme.dart';

class SettingsToggleTile extends StatelessWidget {
  const SettingsToggleTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      activeThumbColor: SalahPalette.emeraldBright,
      secondary: Icon(
        icon,
        size: 19,
        color: value ? SalahPalette.emeraldBright : SalahPalette.textMuted,
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: SalahPalette.textPrimary,
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          color: SalahPalette.textSecondary,
          fontSize: 11,
        ),
      ),
      value: value,
      onChanged: onChanged,
    );
  }
}
