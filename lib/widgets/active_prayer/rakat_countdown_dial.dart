import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../../l10n/app_strings.dart';
import '../../models/prayer_models.dart';
import '../../theme/app_theme.dart';

class RakatCountdownDial extends StatelessWidget {
  const RakatCountdownDial({
    super.key,
    required this.session,
    required this.strings,
    required this.remainingRakatRatio,
    required this.totalSujudRatio,
    required this.holdProgress,
    required this.isInSujud,
    required this.accentColor,
    required this.dialSize,
    required this.counterFontSize,
    required this.lowGlare,
    required this.compactScreen,
    required this.tapFallbackEnabled,
    required this.onTapFallback,
  });

  final PrayerSessionState session;
  final AppStrings strings;
  final double remainingRakatRatio;
  final double totalSujudRatio;
  final double holdProgress;
  final bool isInSujud;
  final Color accentColor;
  final double dialSize;
  final double counterFontSize;
  final bool lowGlare;
  final bool compactScreen;
  final bool tapFallbackEnabled;
  final VoidCallback? onTapFallback;

  @override
  Widget build(BuildContext context) {
    final isComplete = session.isComplete;
    final isFirstTashahhud = session.isSittingFirstTashahhud;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: tapFallbackEnabled ? onTapFallback : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: dialSize,
            height: dialSize,
            child: CustomPaint(
              key: const Key('rakat_countdown_custom_paint'),
              painter: RakatCountdownRingPainter(
                remainingRatio: remainingRakatRatio,
                totalSujudRatio: totalSujudRatio,
                totalSujuds: session.totalSujuds,
                holdProgress: holdProgress,
                accentColor: accentColor,
                sujudRingColor: isFirstTashahhud
                    ? const Color(0xFF38BDF8)
                    : const Color(0xFFF59E0B),
                isInSujud: isInSujud,
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      isComplete
                          ? strings.prayerCompleteHeader
                          : strings.rakatRemainingHeader,
                      style: TextStyle(
                        color: accentColor,
                        fontSize: compactScreen ? 10.5 : 11.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.4,
                      ),
                    ),
                    const SizedBox(height: 2),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 240),
                      child: Text(
                        '${session.rakatsRemaining}',
                        key: const Key('rakats_remaining_value'),
                        style: TextStyle(
                          color: lowGlare
                              ? const Color(0xFFE6FAF2)
                              : Colors.white,
                          fontSize: counterFontSize,
                          height: 0.96,
                          fontWeight: FontWeight.w800,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: SalahPalette.surfaceElevated,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: SalahPalette.borderSubtle),
                      ),
                      child: Text(
                        strings.rakatProgressPill(
                          isComplete: isComplete,
                          currentRakat: session.currentRakat,
                          totalRakats: session.totalRakats,
                        ),
                        style: const TextStyle(
                          color: SalahPalette.textSecondary,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            strings.dialFooterHint(
              isComplete: isComplete,
              tapFallbackEnabled: tapFallbackEnabled,
            ),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: SalahPalette.textMuted,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class RakatCountdownRingPainter extends CustomPainter {
  const RakatCountdownRingPainter({
    required this.remainingRatio,
    required this.totalSujudRatio,
    required this.totalSujuds,
    required this.holdProgress,
    required this.accentColor,
    required this.sujudRingColor,
    required this.isInSujud,
  });

  final double remainingRatio;
  final double totalSujudRatio;
  final int totalSujuds;
  final double holdProgress;
  final Color accentColor;
  final Color sujudRingColor;
  final bool isInSujud;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = (math.min(size.width, size.height) / 2) - 8;
    final innerRadius = outerRadius - 13;

    canvas.drawCircle(
      center,
      innerRadius - 7,
      Paint()..color = const Color(0xFF081410),
    );

    final trackPaint = Paint()
      ..color = const Color(0xFF132D24)
      ..strokeWidth = 8.5
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(center, outerRadius, trackPaint);

    if (remainingRatio > 0) {
      final arcPaint = Paint()
        ..color = accentColor
        ..strokeWidth = 8.5
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: outerRadius),
        -math.pi / 2,
        2 * math.pi * remainingRatio.clamp(0.0, 1.0),
        false,
        arcPaint,
      );
    }

    canvas.drawCircle(
      center,
      innerRadius,
      Paint()
        ..color = sujudRingColor.withValues(alpha: 0.20)
        ..strokeWidth = 5.5
        ..style = PaintingStyle.stroke,
    );

    final sujudStepFraction = 1.0 / math.max(1, totalSujuds);
    final activeSujudArc = holdProgress > 0.02
        ? math
            .max(
              0.04,
              totalSujudRatio - (holdProgress * sujudStepFraction * 0.85),
            )
            .clamp(0.0, 1.0)
        : totalSujudRatio.clamp(0.0, 1.0);

    if (activeSujudArc > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: innerRadius),
        -math.pi / 2,
        2 * math.pi * activeSujudArc,
        false,
        Paint()
          ..color = isInSujud
              ? Color.lerp(sujudRingColor, Colors.white, 0.28)!
              : sujudRingColor
          ..strokeWidth = 5.5
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke,
      );
    }
  }

  @override
  bool shouldRepaint(covariant RakatCountdownRingPainter oldDelegate) {
    return oldDelegate.remainingRatio != remainingRatio ||
        oldDelegate.totalSujudRatio != totalSujudRatio ||
        oldDelegate.totalSujuds != totalSujuds ||
        oldDelegate.holdProgress != holdProgress ||
        oldDelegate.accentColor != accentColor ||
        oldDelegate.sujudRingColor != sujudRingColor ||
        oldDelegate.isInSujud != isInSujud;
  }
}
