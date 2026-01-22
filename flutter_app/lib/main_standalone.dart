/// Standalone version - No external dependencies required (except Flutter SDK)
/// Copy this entire file to your main.dart if you don't want to use google_fonts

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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        fontFamily: 'SF Pro Display',
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  // Colors
  static const Color primaryBlack = Color(0xFF000000);
  static const Color primaryGray = Color(0xFF6B7280);
  static const Color textDark = Color(0xFF374151);
  static const Color textLight = Color(0xFF9CA3AF);
  static const Color buttonDark = Color(0xFF1A1A1A);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: screenHeight * 0.06),

              // Logo/Icon - Paw print in rounded square
              _buildLogo(),

              SizedBox(height: screenHeight * 0.04),

              // Title "Rapid"
              const Text(
                'Rapid',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w800,
                  color: primaryBlack,
                  height: 1.1,
                  letterSpacing: -1,
                ),
              ),

              // Subtitle "Response Team"
              const Text(
                'Response Team',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w800,
                  color: primaryGray,
                  height: 1.1,
                  letterSpacing: -1,
                ),
              ),

              const SizedBox(height: 24),

              // Description
              const Text(
                'Grant location access to see alerts in your district and ensure help reaches you quickly.',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: textDark,
                  height: 1.5,
                ),
              ),

              const Spacer(),

              // Get Started Button
              _buildGetStartedButton(context),

              const SizedBox(height: 24),

              // Footer
              _buildFooter(),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.black,
          width: 2,
        ),
      ),
      child: const Center(
        child: Icon(
          Icons.pets,
          size: 28,
          color: Colors.black,
        ),
      ),
    );
  }

  Widget _buildGetStartedButton(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 64,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _handleGetStarted(context),
          borderRadius: BorderRadius.circular(8),
          child: Row(
            children: [
              // Left section with text
              const Expanded(
                flex: 3,
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.only(left: 24),
                    child: Text(
                      'GET STARTED',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 2,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              // Right section with arrow
              Container(
                width: 80,
                height: double.infinity,
                decoration: const BoxDecoration(
                  color: buttonDark,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(8),
                    bottomRight: Radius.circular(8),
                  ),
                ),
                child: const Center(
                  child: Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 22,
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
    return const Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'SECURE ACCESS',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.5,
              color: textLight,
            ),
          ),
          SizedBox(width: 12),
          CircleAvatar(
            radius: 2,
            backgroundColor: textLight,
          ),
          SizedBox(width: 12),
          Text(
            'PRIVACY ENSURED',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.5,
              color: textLight,
            ),
          ),
        ],
      ),
    );
  }

  void _handleGetStarted(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text(
          'Location Access',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        content: const Text(
          'This app needs location access to show alerts in your district and ensure help reaches you quickly.',
          style: TextStyle(color: textDark),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'DENY',
              style: TextStyle(
                color: primaryGray,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Request location permission here
              // Add: permission_handler or geolocator package
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'ALLOW',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
