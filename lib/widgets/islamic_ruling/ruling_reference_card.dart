import 'package:material_ui/material_ui.dart';
import '../../models/islamic_ruling_models.dart';
import '../../theme/app_theme.dart';

class RulingReferenceCard extends StatelessWidget {
  const RulingReferenceCard({
    super.key,
    required this.reference,
  });

  final ShariahReferenceItem reference;

  @override
  Widget build(BuildContext context) {
    return ModernGlassCard(
      padding: const EdgeInsets.all(15),
      borderRadius: 18,
      borderColor: SalahPalette.borderHighlight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(
                Icons.menu_book_rounded,
                size: 15,
                color: SalahPalette.tealGlow,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  reference.category,
                  style: const TextStyle(
                    color: SalahPalette.tealGlow,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            reference.source,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
            ),
          ),
          if (reference.arabicQuote != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(
                color: const Color(0xFF071510),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: SalahPalette.borderSubtle),
              ),
              child: Text(
                reference.arabicQuote!,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                style: const TextStyle(
                  color: SalahPalette.goldSoft,
                  fontSize: 16.5,
                  height: 1.55,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
          const SizedBox(height: 8),
          Text(
            reference.summary,
            style: const TextStyle(
              color: SalahPalette.textSecondary,
              fontSize: 12.5,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}
