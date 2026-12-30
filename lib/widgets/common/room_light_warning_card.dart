import 'package:material_ui/material_ui.dart';
import '../../theme/app_theme.dart';

class RoomLightWarningCard extends StatelessWidget {
  const RoomLightWarningCard({
    super.key,
    required this.title,
    required this.body,
  });

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return ModernGlassCard(
      key: const Key('turn_light_on_warning_card'),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      borderRadius: 18,
      gradientColors: const [
        Color(0xFF281D0B),
        Color(0xFF171208),
      ],
      borderColor: const Color(0xFFD97706),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: const Color(0xFFF59E0B).withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.lightbulb_rounded,
              color: Color(0xFFFBBF24),
              size: 19,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFFFDE68A),
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  body,
                  style: const TextStyle(
                    color: Color(0xFFE2E8F0),
                    fontSize: 11.5,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ActiveLightWarningStrip extends StatelessWidget {
  const ActiveLightWarningStrip({
    super.key,
    required this.message,
    required this.isLowAmbientLight,
  });

  final String message;
  final bool isLowAmbientLight;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const Key('active_light_warning_note'),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: isLowAmbientLight
            ? const Color(0xFF3B2307)
            : const Color(0xFF22190A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isLowAmbientLight
              ? const Color(0xFFF59E0B)
              : const Color(0xFFB45309),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.lightbulb_rounded,
            size: 15,
            color: isLowAmbientLight
                ? const Color(0xFFFCD34D)
                : const Color(0xFFF59E0B),
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              message,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFFFDE68A),
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
