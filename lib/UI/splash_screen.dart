import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visitorapp/UI/welcome.dart';
import 'package:visitorapp/Util/app_images.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Get.off(() => const MyHomePage(title: 'Welcome to visitor app'));
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    // Base dimensions from Figma (414x852)
    final scale = width / 414.0;
    
    // Exact sizes from Figma specs
    final vectorSize = 453.97 * scale; // Decorative vector border
    final welcomeFontSize = 32.0 * scale; // Adjusted for WELCOME text
    final checkInFontSize = 16.0 * scale; // Smaller for check-in text
    final loadingFontSize = 14.0 * scale; // Smaller for loading text

    return Scaffold(
      body: Container(
        width: width,
        height: height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF2AACC2), // #2AACC2
              Color(0xFF077DFA), // #077DFA
            ],
          ),
        ),
        child: Stack(
          children: [
            // Background Graphic (Vector 40) - Absolute Positioned
            Positioned(
              top: -79.62 * scale,
              left: -10.85 * scale,
              child: Transform.rotate(
                angle: -3.3 * (pi / 180), // -3.3 degrees
                child: SizedBox(
                  width: vectorSize, // 453.97
                  height: 450.8 * scale, // Height from specs
                  child: Image.asset(
                    AppImages.splashGraphic,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            
            // Main content - centered
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   // Logo Image centered
                  SizedBox(
                    width: 288.0 * scale * 2, // Width constraint for alignment
                    height: 288.0 * scale * 2,
                    child: Center(
                      child: SizedBox(
                        width: 241.0 * scale, // Exact icon width
                        height: 214.0 * scale, // Exact icon height
                        child: Image.asset(
                          AppImages.splashLogo,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                  
                  SizedBox(height: height * 0.02),
                  
                  // WELCOME Text (all caps)
                  Text(
                    'WELCOME',
                    style: TextStyle(
                      fontFamily: 'Alegreya Sans SC',
                      fontSize: welcomeFontSize,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                      letterSpacing: 2.0,
                      height: 1.0,
                    ),
                  ),
                  
                  SizedBox(height: height * 0.02),
                  
                  // VISITORS PLEASE CHECK-IN Text (all caps)
                  Text(
                    'VISITORS PLEASE CHECK-IN',
                    style: TextStyle(
                      fontFamily: 'Alegreya Sans SC',
                      fontSize: checkInFontSize,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                      letterSpacing: 1.0,
                      height: 1.0,
                    ),
                  ),
                ],
              ),
            ),

            // Loading Text at Bottom
            Positioned(
              bottom: height * 0.05,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  'LOADING.....',
                  style: TextStyle(
                    fontFamily: 'Alegreya Sans SC',
                    fontSize: loadingFontSize,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                    letterSpacing: 1.0,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
