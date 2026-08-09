import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_constants.dart';

class GoldDiamondLogo extends StatelessWidget {
  final double size;
  final bool showTagline;
  final bool darkBackground;

  const GoldDiamondLogo({
    super.key,
    this.size = 120,
    this.showTagline = true,
    this.darkBackground = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Diamond icon with gold glow
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const RadialGradient(
              colors: [
                Color(0x33D4AF37),
                Color(0x00D4AF37),
              ],
              radius: 0.8,
            ),
          ),
          child: Center(
            child: ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFF5E6A3),
                  Color(0xFFD4AF37),
                  Color(0xFFB8941F),
                ],
              ).createShader(bounds),
              child: Icon(
                Icons.diamond_rounded,
                size: size * 0.6,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Brand name
        Text(
          'PONKUDAM',
          style: GoogleFonts.poppins(
            fontSize: size * 0.2,
            fontWeight: FontWeight.w700,
            letterSpacing: 4,
            color: darkBackground
                ? AppConstants.primaryGold
                : AppConstants.secondaryDark,
          ),
        ),
        const SizedBox(height: 4),
        // Subtitle with decorative lines
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildDecorativeLine(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'GOLD & DIAMOND',
                style: GoogleFonts.poppins(
                  fontSize: size * 0.1,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 3,
                  color: darkBackground
                      ? AppConstants.primaryGold.withValues(alpha: 0.8)
                      : AppConstants.textSecondary,
                ),
              ),
            ),
            _buildDecorativeLine(),
          ],
        ),
        if (showTagline) ...[
          const SizedBox(height: 12),
          Text(
            AppConstants.appTagline,
            style: GoogleFonts.poppins(
              fontSize: size * 0.08,
              fontWeight: FontWeight.w300,
              fontStyle: FontStyle.italic,
              letterSpacing: 1.5,
              color: darkBackground
                  ? AppConstants.primaryGold.withValues(alpha: 0.6)
                  : AppConstants.textSecondary.withValues(alpha: 0.7),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDecorativeLine() {
    return Container(
      width: 30,
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppConstants.primaryGold.withValues(alpha: 0.0),
            AppConstants.primaryGold,
            AppConstants.primaryGold.withValues(alpha: 0.0),
          ],
        ),
      ),
    );
  }
}
