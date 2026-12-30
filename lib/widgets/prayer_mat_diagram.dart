import 'package:material_ui/material_ui.dart';
import '../l10n/app_strings.dart';
import '../models/prayer_models.dart';
import '../theme/app_theme.dart';

/// Modern illustrated Prayer Mat layout matching the user's diagram:
///  - Top circle: Head (Sujud prostration zone)
///  - Center capsule: Phone (face-up under chest canopy with 3-sensor radar rings)
///  - Bottom image: Realistic Feet (Qiyam standing position)
class PrayerMatDiagram extends StatelessWidget {
  const PrayerMatDiagram({
    super.key,
    this.isPhoneCovered = false,
    this.compact = false,
    this.strings = const AppStrings(AppLanguage.bangla),
  });

  final bool isPhoneCovered;
  final bool compact;
  final AppStrings strings;

  @override
  Widget build(BuildContext context) {
    final height = compact ? 158.0 : 196.0;
    final width = compact ? 108.0 : 132.0;

    return Row(
      children: [
        Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: SalahPalette.emerald.withValues(alpha: 0.12),
                blurRadius: 20,
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _PrayerMatPainter(isPhoneCovered: isPhoneCovered),
                ),
              ),
              Positioned(
                bottom: height * 0.065,
                child: Image.asset(
                  'assets/images/prayer_feet.png',
                  key: const Key('prayer_mat_real_feet_image'),
                  width: width * 0.56,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _PlacementStep(
                badge: '1',
                color: SalahPalette.goldSoft,
                label: strings.matHeadLabel,
                detail: strings.matHeadDetail,
              ),
              const SizedBox(height: 12),
              _PlacementStep(
                badge: '2',
                color: SalahPalette.emeraldBright,
                label: strings.matPhoneLabel,
                detail: strings.matPhoneDetail,
              ),
              const SizedBox(height: 12),
              _PlacementStep(
                badge: '3',
                color: SalahPalette.textSecondary,
                label: strings.matFeetLabel,
                detail: strings.matFeetDetail,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PlacementStep extends StatelessWidget {
  const _PlacementStep({
    required this.badge,
    required this.color,
    required this.label,
    required this.detail,
  });

  final String badge;
  final Color color;
  final String label;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 22,
          height: 22,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(7),
            border: Border.all(color: color.withValues(alpha: 0.55)),
          ),
          child: Text(
            badge,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: SalahPalette.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                detail,
                style: const TextStyle(
                  color: SalahPalette.textSecondary,
                  fontSize: 11.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PrayerMatPainter extends CustomPainter {
  const _PrayerMatPainter({required this.isPhoneCovered});

  final bool isPhoneCovered;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final matRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(2, 2, w - 4, h - 4),
      const Radius.circular(16),
    );

    final matGradient = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF102A22), Color(0xFF071510)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    canvas.drawRRect(matRect, matGradient);
    canvas.drawRRect(
      matRect,
      Paint()
        ..color = SalahPalette.borderHighlight
        ..strokeWidth = 1.6
        ..style = PaintingStyle.stroke,
    );

    // Decorative Mihrab arch
    final archPath = Path()
      ..moveTo(11, h - 12)
      ..lineTo(11, h * 0.25)
      ..quadraticBezierTo(w * 0.5, 8, w - 11, h * 0.25)
      ..lineTo(w - 11, h - 12);
    canvas.drawPath(
      archPath,
      Paint()
        ..color = const Color(0xFF1B4336)
        ..strokeWidth = 1.1
        ..style = PaintingStyle.stroke,
    );

    // 1. Head halo at top
    final headCenter = Offset(w * 0.5, h * 0.19);
    final headRadius = w * 0.12;
    canvas.drawCircle(
      headCenter,
      headRadius,
      Paint()..color = SalahPalette.gold.withValues(alpha: 0.18),
    );
    canvas.drawCircle(
      headCenter,
      headRadius,
      Paint()
        ..color = SalahPalette.goldSoft
        ..strokeWidth = 1.8
        ..style = PaintingStyle.stroke,
    );

    // 2. Phone in center with sensor radar rings
    final phoneCenter = Offset(w * 0.5, h * 0.47);
    final phoneW = w * 0.22;
    final phoneH = h * 0.20;

    canvas.drawCircle(
      phoneCenter,
      phoneH * 0.68,
      Paint()
        ..color = SalahPalette.emerald.withValues(
          alpha: isPhoneCovered ? 0.28 : 0.12,
        ),
    );
    canvas.drawCircle(
      phoneCenter,
      phoneH * 0.68,
      Paint()
        ..color = SalahPalette.emeraldBright.withValues(alpha: 0.24)
        ..strokeWidth = 1.0
        ..style = PaintingStyle.stroke,
    );

    final phoneRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: phoneCenter, width: phoneW, height: phoneH),
      const Radius.circular(6),
    );
    canvas.drawRRect(
      phoneRect,
      Paint()
        ..color = isPhoneCovered
            ? const Color(0xFF065F46)
            : const Color(0xFF08221B),
    );
    canvas.drawRRect(
      phoneRect,
      Paint()
        ..color = SalahPalette.emeraldBright
        ..strokeWidth = 1.8
        ..style = PaintingStyle.stroke,
    );
    canvas.drawCircle(
      Offset(w * 0.5, phoneCenter.dy - phoneH * 0.33),
      2.0,
      Paint()..color = SalahPalette.tealGlow,
    );
  }

  @override
  bool shouldRepaint(covariant _PrayerMatPainter oldDelegate) {
    return oldDelegate.isPhoneCovered != isPhoneCovered;
  }
}
