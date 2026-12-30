import 'package:material_ui/material_ui.dart';
import '../../theme/app_theme.dart';

class HomeTopHeader extends StatelessWidget {
  const HomeTopHeader({
    super.key,
    required this.versionShort,
    required this.subtitle,
    required this.logLabel,
    required this.onOpenHistory,
    required this.onOpenSettings,
  });

  final String versionShort;
  final String subtitle;
  final String logLabel;
  final VoidCallback onOpenHistory;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFF10B981),
                Color(0xFF059669),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: SalahPalette.emerald.withValues(alpha: 0.30),
                blurRadius: 14,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(
            Icons.mosque_rounded,
            color: Color(0xFF022C22),
            size: 22,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Flexible(
                    child: Text(
                      'Rafiqun',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: SalahPalette.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    key: const Key('home_app_version_badge'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: SalahPalette.emerald.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: SalahPalette.emeraldBright.withValues(
                          alpha: 0.45,
                        ),
                      ),
                    ),
                    child: Text(
                      versionShort,
                      style: const TextStyle(
                        color: SalahPalette.emeraldBright,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        fontFeatures: [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: SalahPalette.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        ModernGlassCard(
          key: const Key('open_history_button'),
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
          borderRadius: 14,
          onTap: onOpenHistory,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.history_rounded,
                size: 17,
                color: SalahPalette.emeraldBright,
              ),
              const SizedBox(width: 5),
              Text(
                logLabel,
                style: const TextStyle(
                  color: SalahPalette.textPrimary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        ModernGlassCard(
          key: const Key('open_settings_button'),
          padding: const EdgeInsets.all(9),
          borderRadius: 14,
          onTap: onOpenSettings,
          child: const Icon(
            Icons.settings_rounded,
            size: 19,
            color: SalahPalette.textPrimary,
          ),
        ),
      ],
    );
  }
}
