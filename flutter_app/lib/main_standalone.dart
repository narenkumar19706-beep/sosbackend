/// Standalone version - No external dependencies required (except Flutter SDK)
/// Copy this entire file to your main.dart for a single-file implementation
/// This is a 100% pixel-perfect conversion of the HTML/Tailwind design

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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

  // Colors from Tailwind CSS
  static const Color bgWhite = Color(0xFFFFFFFF);
  static const Color textBlack = Color(0xFF000000);
  static const Color graySubtitle = Color(0xFF9CA3AF); // text-[#9CA3AF]
  static const Color gray200 = Color(0xFFE5E7EB); // text-gray-200
  static const Color gray800 = Color(0xFF1F2937); // bg-gray-800

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgWhite,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 448), // max-w-md
            child: SizedBox(
              height: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top content - px-8 pt-16
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 32, // px-8 = 2rem = 32px
                      right: 32,
                      top: 64, // pt-16 = 4rem = 64px
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Logo - mb-8
                        _buildLogo(),
                        const SizedBox(height: 32), // mb-8 = 2rem = 32px

                        // Title Section - mb-10
                        _buildTitle(),
                        const SizedBox(height: 40), // mb-10 = 2.5rem = 40px

                        // Description - max-w-[320px]
                        _buildDescription(),
                      ],
                    ),
                  ),

                  const Spacer(), // mt-auto

                  // Bottom section - px-8 pb-4 space-y-6
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 32, // px-8
                      right: 32,
                      bottom: 16, // pb-4 = 1rem = 16px
                    ),
                    child: Column(
                      children: [
                        // Get Started Button
                        _buildGetStartedButton(context),
                        const SizedBox(height: 24), // space-y-6 = 1.5rem = 24px

                        // Footer - pb-8
                        _buildFooter(),
                        const SizedBox(height: 32), // pb-8 = 2rem = 32px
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
      width: 48, // w-12 = 3rem = 48px
      height: 48, // h-12 = 3rem = 48px
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(
          color: textBlack,
          width: 1, // border (default 1px)
        ),
      ),
      padding: const EdgeInsets.all(8), // p-2 = 0.5rem = 8px
      child: const Center(
        child: Icon(
          Icons.pets,
          size: 24, // text-2xl = 1.5rem = 24px
          color: textBlack,
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // "Rapid" - text-[40px] font-extrabold leading-[1.1] tracking-tight text-black
        Text(
          'Rapid',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 40,
            fontWeight: FontWeight.w800, // font-extrabold
            color: textBlack,
            height: 1.1, // leading-[1.1]
            letterSpacing: -0.5, // tracking-tight
          ),
        ),
        // "Response Team" - text-[40px] font-extrabold leading-[1.1] tracking-tight text-[#9CA3AF]
        Text(
          'Response Team',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 40,
            fontWeight: FontWeight.w800, // font-extrabold
            color: graySubtitle,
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
      child: const Text(
        'Grant location access to see alerts in your district and ensure help reaches you quickly.',
        style: TextStyle(
          fontFamily: 'Inter',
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
      height: 64, // h-16 = 4rem = 64px
      child: Material(
        color: textBlack, // bg-black
        child: InkWell(
          onTap: () => _handleGetStarted(context),
          splashColor: gray800, // active:bg-gray-800
          highlightColor: gray800.withOpacity(0.5),
          child: Row(
            children: [
              // Text section - flex-grow text-center
              Expanded(
                child: Center(
                  child: Text(
                    'GET STARTED',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14, // text-sm = 0.875rem = 14px
                      fontWeight: FontWeight.w700, // font-bold
                      color: Colors.white,
                      letterSpacing: 14 * 0.2, // tracking-[0.2em] = 0.2 * fontSize
                    ),
                  ),
                ),
              ),

              // Vertical divider - h-full w-px bg-white/20
              Container(
                width: 1, // w-px
                height: double.infinity, // h-full
                color: Colors.white.withOpacity(0.2), // bg-white/20
              ),

              // Arrow section - w-16 h-full
              const SizedBox(
                width: 64, // w-16 = 4rem = 64px
                height: double.infinity,
                child: Center(
                  child: Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 24, // text-2xl = 1.5rem = 24px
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
    // font-mono text-[10px] letter-spacing-widest text-[#9CA3AF] uppercase
    const footerTextStyle = TextStyle(
      fontFamily: 'JetBrains Mono', // font-mono
      fontSize: 10, // text-[10px]
      fontWeight: FontWeight.w400,
      color: graySubtitle, // text-[#9CA3AF]
      letterSpacing: 10 * 0.15, // letter-spacing: 0.15em
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('SECURE ACCESS', style: footerTextStyle),
        const SizedBox(width: 12), // gap-3 = 0.75rem = 12px
        const Text(
          '•',
          style: TextStyle(
            fontFamily: 'JetBrains Mono',
            fontSize: 10,
            color: gray200, // text-gray-200
          ),
        ),
        const SizedBox(width: 12), // gap-3
        const Text('PRIVACY ENSURED', style: footerTextStyle),
      ],
    );
  }

  void _handleGetStarted(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero, // borderRadius: DEFAULT: "0px"
        ),
        title: const Text(
          'Location Access',
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w700,
            color: textBlack,
          ),
        ),
        content: const Text(
          'This app needs location access to show alerts in your district and ensure help reaches you quickly.',
          style: TextStyle(
            fontFamily: 'Inter',
            color: textBlack,
            height: 1.4,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'DENY',
              style: TextStyle(
                fontFamily: 'Inter',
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
                // Request location permission here
                // Use geolocator or permission_handler package
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Text(
                  'ALLOW',
                  style: TextStyle(
                    fontFamily: 'Inter',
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
