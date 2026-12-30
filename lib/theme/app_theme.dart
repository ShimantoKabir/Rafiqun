import 'package:material_ui/material_ui.dart';

class SalahPalette {
  const SalahPalette._();

  // Deep OLED & Midnight Emerald Canvas
  static const Color pitchBlack = Color(0xFF030706);
  static const Color obsidian = Color(0xFF050D0A);
  static const Color surface = Color(0xFF0A1713);
  static const Color surfaceElevated = Color(0xFF10241D);

  // Hairline Borders
  static const Color borderSubtle = Color(0xFF17332A);
  static const Color borderHighlight = Color(0xFF255444);

  // Primary Brand Accents
  static const Color emerald = Color(0xFF10B981);
  static const Color emeraldBright = Color(0xFF34D399);
  static const Color tealGlow = Color(0xFF2DD4BF);

  // Champagne Gold (Tashahhud & Islamic Calligraphic Accents)
  static const Color gold = Color(0xFFF59E0B);
  static const Color goldSoft = Color(0xFFFBBF24);

  // Text Hierarchy
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);
}

class SalahTheme {
  const SalahTheme._();

  static ThemeData dark() {
    final base = ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      scaffoldBackgroundColor: SalahPalette.obsidian,
      colorScheme: const ColorScheme.dark(
        primary: SalahPalette.emerald,
        secondary: SalahPalette.tealGlow,
        tertiary: SalahPalette.goldSoft,
        surface: SalahPalette.surface,
        onPrimary: Color(0xFF022C22),
        onSurface: SalahPalette.textPrimary,
      ),
    );

    return base.copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          visualDensity: VisualDensity.compact,
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          side: const WidgetStatePropertyAll(
            BorderSide(color: SalahPalette.borderHighlight),
          ),
        ),
      ),
    );
  }
}

/// Modern layered Bento card with subtle gradient sheen, soft shadow, and Material ink support.
class ModernGlassCard extends StatelessWidget {
  const ModernGlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.borderRadius = 24,
    this.borderColor,
    this.gradientColors,
    this.glowColor,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color? borderColor;
  final List<Color>? gradientColors;
  final Color? glowColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(borderRadius);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          colors: gradientColors ??
              const [
                SalahPalette.surfaceElevated,
                SalahPalette.surface,
              ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: borderColor ?? SalahPalette.borderSubtle,
          width: 1.15,
        ),
        boxShadow: [
          if (glowColor != null)
            BoxShadow(
              color: glowColor!.withValues(alpha: 0.16),
              blurRadius: 28,
              spreadRadius: 1,
            )
          else
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.30),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: onTap != null
            ? InkWell(
                onTap: onTap,
                borderRadius: radius,
                child: Padding(padding: padding, child: child),
              )
            : Padding(padding: padding, child: child),
      ),
    );
  }
}
