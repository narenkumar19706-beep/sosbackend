import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const RapidResponseApp());
}

class RapidResponseApp extends StatelessWidget {
  const RapidResponseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rapid Response Team',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFFFFF),
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  // Colors from Tailwind
  static const Color bgWhite = Color(0xFFFFFFFF);
  static const Color textBlack = Color(0xFF000000);
  static const Color graySubtitle = Color(0xFF9CA3AF);
  static const Color gray200 = Color(0xFFE5E7EB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgWhite,
      body: SafeArea(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 448), // max-w-md
          child: SizedBox(
            height: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top content with px-8 pt-16
                Padding(
                  padding: const EdgeInsets.only(
                    left: 32, // px-8
                    right: 32,
                    top: 64, // pt-16
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Logo - mb-8 (32px)
                      _buildLogo(),
                      const SizedBox(height: 32), // mb-8

                      // Title Section - mb-10 (40px)
                      _buildTitle(),
                      const SizedBox(height: 40), // mb-10

                      // Description
                      _buildDescription(),
                    ],
                  ),
                ),

                const Spacer(), // mt-auto

                // Bottom section - px-8 pb-4
                Padding(
                  padding: const EdgeInsets.only(
                    left: 32, // px-8
                    right: 32,
                    bottom: 16, // pb-4
                  ),
                  child: Column(
                    children: [
                      // Get Started Button
                      _buildGetStartedButton(context),
                      const SizedBox(height: 24), // space-y-6

                      // Footer - pb-8 (32px)
                      _buildFooter(),
                      const SizedBox(height: 32), // pb-8
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 48, // w-12
      height: 48, // h-12
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(
          color: textBlack,
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(8), // p-2
      child: const Center(
        child: Icon(
          Icons.pets,
          size: 24, // text-2xl
          color: textBlack,
        ),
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
            fontSize: 40, // text-[40px]
            fontWeight: FontWeight.w800, // font-extrabold
            color: textBlack,
            height: 1.1, // leading-[1.1]
            letterSpacing: -0.5, // tracking-tight
          ),
        ),
        Text(
          'Response Team',
          style: GoogleFonts.inter(
            fontSize: 40, // text-[40px]
            fontWeight: FontWeight.w800, // font-extrabold
            color: graySubtitle, // text-[#9CA3AF]
            height: 1.1, // leading-[1.1]
            letterSpacing: -0.5, // tracking-tight
          ),
        ),
      ],
    );
  }

  Widget _buildDescription() {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 320), // max-w-[320px]
      child: Text(
        'Grant location access to see alerts in your district and ensure help reaches you quickly.',
        style: GoogleFonts.inter(
          fontSize: 19, // text-[19px]
          fontWeight: FontWeight.w500, // font-medium
          color: textBlack,
          height: 1.4, // leading-[1.4]
        ),
      ),
    );
  }

  Widget _buildGetStartedButton(BuildContext context) {
    return SizedBox(
      width: double.infinity, // w-full
      height: 64, // h-16
      child: Material(
        color: textBlack, // bg-black
        child: InkWell(
          onTap: () => _handleGetStarted(context),
          splashColor: const Color(0xFF1F2937), // active:bg-gray-800
          child: Row(
            children: [
              // Text section - flex-grow
              Expanded(
                child: Center(
                  child: Text(
                    'GET STARTED',
                    style: GoogleFonts.inter(
                      fontSize: 14, // text-sm
                      fontWeight: FontWeight.w700, // font-bold
                      color: Colors.white,
                      letterSpacing: 14 * 0.2, // tracking-[0.2em]
                    ),
                  ),
                ),
              ),

              // Divider - h-full w-px bg-white/20
              Container(
                width: 1,
                height: double.infinity,
                color: Colors.white.withOpacity(0.2),
              ),

              // Arrow section - w-16
              SizedBox(
                width: 64, // w-16
                height: double.infinity,
                child: const Center(
                  child: Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 24, // text-2xl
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
            fontSize: 10, // text-[10px]
            fontWeight: FontWeight.w400,
            color: graySubtitle, // text-[#9CA3AF]
            letterSpacing: 10 * 0.15, // letter-spacing: 0.15em
          ),
        ),
        const SizedBox(width: 12), // gap-3
        Text(
          '•',
          style: GoogleFonts.jetBrainsMono(
            fontSize: 10,
            color: gray200, // text-gray-200
          ),
        ),
        const SizedBox(width: 12), // gap-3
        Text(
          'PRIVACY ENSURED',
          style: GoogleFonts.jetBrainsMono(
            fontSize: 10, // text-[10px]
            fontWeight: FontWeight.w400,
            color: graySubtitle, // text-[#9CA3AF]
            letterSpacing: 10 * 0.15, // letter-spacing: 0.15em
          ),
        ),
      ],
    );
  }

  void _handleGetStarted(BuildContext context) {
    // Navigate to next screen or request location permission
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
        ),
        title: Text(
          'Location Access',
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w700,
            color: textBlack,
          ),
        ),
        content: Text(
          'This app needs location access to show alerts in your district and ensure help reaches you quickly.',
          style: GoogleFonts.inter(
            color: textBlack,
            height: 1.4,
          ),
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
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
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
