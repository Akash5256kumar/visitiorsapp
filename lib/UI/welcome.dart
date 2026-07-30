import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:visitorapp/Util/app_images.dart';
import 'package:visitorapp/routes/route_names.dart';

class MyHomePage extends StatefulWidget {
  final String? title;
  const MyHomePage({super.key, this.title});

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final scale = width / 414.0; // Responsive scaling
    final vectorSize = 453.97 * scale;

    return Scaffold(
      body: Column(
        children: [
          // Top section - White background with reception desk
          Expanded(
            flex: 45,
            child: Container(
              width: width,
              color: Colors.white,
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 20,
                left: 20,
                right: 20,
                bottom: 10,
              ),
              child: SvgPicture.asset(
                AppImages.welcomeIllustration,
                fit: BoxFit.contain,
              ),
            ),
          ),

          // Bottom section - Gradient background with buttons
          Expanded(
            flex: 55,
            child: Container(
              width: width,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF27A8C7), // #27A8C7
                    Color(0xFF037BFB), // #037BFB
                  ],
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(46.0),
                  topRight: Radius.circular(46.0),
                ),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(46.0),
                  topRight: Radius.circular(46.0),
                ),
                child: Stack(
                  children: [
                    // Background Graphic (Vector 40)
                    Positioned(
                      top: -79.62 * scale,
                      left: -10.85 * scale,
                      child: Opacity(
                        opacity: 1, // 10% opacity as per Figma
                        child: Transform.rotate(
                          angle: -3.3 * (pi / 180), // -3.3 degrees
                          child: SizedBox(
                            width: vectorSize,
                            height: 450.8 * scale,
                            child: Image.asset(
                              AppImages.splashGraphic,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ),
                    
                    // Buttons
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Visitor Button
                          _buildActionButton(
                            context: context,
                            label: 'VISITOR',
                            onPressed: () {
                              Get.toNamed(RouteNames.addVisitor);
                            },
                          ),
                          const SizedBox(height: 16),

                          // Parent Button
                          _buildActionButton(
                            context: context,
                            label: 'PARENT',
                            onPressed: () {
                              Get.toNamed(RouteNames.addParents);
                            },
                          ),
                          const SizedBox(height: 16),

                          // VIP Visitor Button
                          _buildActionButton(
                            context: context,
                            label: 'VIP VISITOR',
                            onPressed: () {
                              Get.toNamed(RouteNames.addVipVisitor);
                            },
                          ),
                          const SizedBox(height: 16),

                          // Check Out Button
                          _buildActionButton(
                            context: context,
                            label: 'CHECK OUT',
                            onPressed: () {
                              Get.toNamed(RouteNames.checkOut);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required BuildContext context,
    required String label,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 2,
          shadowColor: Colors.black26,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w400,
                letterSpacing: 0.5,
              ),
            ),
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: Colors.black,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
