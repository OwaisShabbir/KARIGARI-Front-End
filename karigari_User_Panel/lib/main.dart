import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart'; // Isay import karein
import 'sign_up.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode, // Sirf Debug mode mein mobile frame dikhayega
      builder: (context) => const KarigariApp(), 
    ),
  );
}

class KarigariApp extends StatelessWidget {
  const KarigariApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      // --- Device Preview Settings ---
      useInheritedMediaQuery: true, // Zaroori hai mobile frame ke liye
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      // -------------------------------

      theme: ThemeData(
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Color(0xFF473C33)),
        ),
      ),
      home: const KarigariOnboarding(),
    );
  }
}

class KarigariOnboarding extends StatelessWidget {
  const KarigariOnboarding({super.key});

  static const Color solidSage = Color(0xFFABC270);
  static const Color sunsetOrange = Color(0xFFFDA769);
  static const Color darkMocha = Color(0xFF473C33);
  static const Color softCream = Color(0xFFF9F7F2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softCream,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 3),

            // Logo Section
            Center(
              child: Container(
                height: 220,
                width: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: solidSage.withOpacity(0.1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Image.asset(
                    'assets/your_logo.png',
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: solidSage.withOpacity(0.3)),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.brush_rounded,
                            size: 60,
                            color: solidSage,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            const Text(
              'KARIGARI',
              style: TextStyle(
                color: darkMocha,
                fontSize: 42,
                fontWeight: FontWeight.w800,
                letterSpacing: 8,
              ),
            ),

            const Text(
              'HANDCRAFTED AI EXCELLENCE',
              style: TextStyle(
                color: solidSage,
                fontSize: 13,
                fontWeight: FontWeight.w600,
                letterSpacing: 3,
              ),
            ),

            const Spacer(flex: 3),

            const Text(
              'EXPERIENCE PREMIUM TEXTILES & AI DESIGN',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: darkMocha,
                fontSize: 12,
                letterSpacing: 1.0,
                fontWeight: FontWeight.w400,
              ),
            ),

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 45),
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignupScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: sunsetOrange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 4,
                    shadowColor: sunsetOrange.withOpacity(0.4),
                  ),
                  child: const Text(
                    'Get Started',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(width: 30, height: 1.5, color: solidSage.withOpacity(0.4)),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'ESTABLISHED 2026',
                    style: TextStyle(
                      color: darkMocha,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2,
                    ),
                  ),
                ),
                Container(width: 30, height: 1.5, color: solidSage.withOpacity(0.4)),
              ],
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}