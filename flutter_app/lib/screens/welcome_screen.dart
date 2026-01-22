import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// WelcomeScreen - Pixel-perfect conversion from HTML/Tailwind
/// 
/// Tailwind spacing reference:
/// - px-8 = 32px (2rem)
/// - pt-16 = 64px (4rem)
/// - mb-8 = 32px (2rem)
/// - mb-10 = 40px (2.5rem)
/// - pb-4 = 16px (1rem)
/// - pb-8 = 32px (2rem)
/// - space-y-6 = 24px (1.5rem)
/// - gap-3 = 12px (0.75rem)
/// - w-12/h-12 = 48px (3rem)
/// - w-16/h-16 = 64px (4rem)
/// - max-w-md = 448px

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  // Colors from Tailwind config
  static const Color bgWhite = Color(0xFFFFFFFF);
  static const Color textBlack = Color(0xFF000000);
  static const Color graySubtitle = Color(0xFF9CA3AF);
  static const Color gray200 = Color(0xFFE5E7EB);
  static const Color gray800 = Color(0xFF1F2937);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgWhite,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 448),
            child: SizedBox(
              height: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top content
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 32,
                      right: 32,
                      top: 64,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLogo(),
                        const SizedBox(height: 32),
                        _buildTitle(),
                        const SizedBox(height: 40),
                        _buildDescription(),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // Bottom section
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 32,
                      right: 32,
                      bottom: 16,
                    ),
                    child: Column(
                      children: [
                        _buildGetStartedButton(context),
                        const SizedBox(height: 24),
                        _buildFooter(),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(color: textBlack, width: 1),
      ),
      padding: const EdgeInsets.all(8),
      child: const Center(
        child: Icon(Icons.pets, size: 24, color: textBlack),
      ),
    );
  }

  Widget _buildTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Rapid',
          style: GoogleFonts.inter(
            fontSize: 40,
            fontWeight: FontWeight.w800,
            color: textBlack,
            height: 1.1,
            letterSpacing: -0.5,
          ),
        ),
        Text(
          'Response Team',
          style: GoogleFonts.inter(
            fontSize: 40,
            fontWeight: FontWeight.w800,
            color: graySubtitle,
            height: 1.1,
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildDescription() {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 320),
      child: Text(
        'Grant location access to see alerts in your district and ensure help reaches you quickly.',
        style: GoogleFonts.inter(
          fontSize: 19,
          fontWeight: FontWeight.w500,
          color: textBlack,
          height: 1.4,
        ),
      ),
    );
  }

  Widget _buildGetStartedButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 64,
      child: Material(
        color: textBlack,
        child: InkWell(
          onTap: () => _handleGetStarted(context),
          splashColor: gray800,
          highlightColor: gray800.withOpacity(0.5),
          child: Row(
            children: [
              Expanded(
                child: Center(
                  child: Text(
                    'GET STARTED',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 14 * 0.2,
                    ),
                  ),
                ),
              ),
              Container(
                width: 1,
                height: double.infinity,
                color: Colors.white.withOpacity(0.2),
              ),
              const SizedBox(
                width: 64,
                height: double.infinity,
                child: Center(
                  child: Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'SECURE ACCESS',
          style: GoogleFonts.jetBrainsMono(
            fontSize: 10,
            fontWeight: FontWeight.w400,
            color: graySubtitle,
            letterSpacing: 10 * 0.15,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          '•',
          style: GoogleFonts.jetBrainsMono(
            fontSize: 10,
            color: gray200,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          'PRIVACY ENSURED',
          style: GoogleFonts.jetBrainsMono(
            fontSize: 10,
            fontWeight: FontWeight.w400,
            color: graySubtitle,
            letterSpacing: 10 * 0.15,
          ),
        ),
      ],
    );
  }

  void _handleGetStarted(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        title: Text(
          'Location Access',
          style: GoogleFonts.inter(fontWeight: FontWeight.w700, color: textBlack),
        ),
        content: Text(
          'This app needs location access to show alerts in your district and ensure help reaches you quickly.',
          style: GoogleFonts.inter(color: textBlack, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'DENY',
              style: GoogleFonts.inter(
                color: graySubtitle,
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              ),
            ),
          ),
          Material(
            color: textBlack,
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
                // Request location permission
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Text(
                  'ALLOW',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
