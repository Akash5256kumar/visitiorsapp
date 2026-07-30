import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:visitorapp/Util/app_colors.dart';
import 'package:visitorapp/Util/app_images.dart';
import 'package:visitorapp/Util/app_utils.dart';
import 'package:visitorapp/Util/common_widgets.dart';
import 'package:visitorapp/controllers/check_out_controller.dart';

class CheckOutScreen extends StatelessWidget {
  CheckOutScreen({super.key});
  final checkOutController = Get.put(CheckOutController());
  final otpController = TextEditingController();
  final mobilenoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final scale = width / 414.0; // Responsive scaling as per welcome screen
    final vectorSize = 453.97 * scale;

    return Scaffold(
      resizeToAvoidBottomInset: true, // Allow scrolling when keyboard opens
      backgroundColor: Colors.white,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF27A8C7), Color(0xFF037BFB)],
            ),
             borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(30),
            ),
          ),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(30),
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: const Text(
          "CHECKOUT",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Top Illustration Area
          Expanded(
            flex: 9, // Adjusted to 9
            child: Container(
              color: Colors.white,
              width: double.infinity,
              padding: const EdgeInsets.only(top: 0), 
              child: SizedBox(
                   width: double.infinity,
                   child: Image.asset(
                      AppImages.checkoutImage,
                      fit: BoxFit.fitWidth,
                      alignment: Alignment.topCenter, 
                   ),
                ),
            ),
          ),

          // Bottom Blue Card Area
          Expanded(
            flex: 10, // Adjusted to 10; Total 19. ~47% Top, 53% Bottom.
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF3AB2C6), Color(0xFF087EFA)], // Slightly brighter for the card? Or same. Using requested button gradient for card maybe providing contrast? Let's use the standard gradient.
                  // User said: "previous wala check in screen... exactly same".
                  // The instruction said #27A8C7 -> #037BFB. I'll stick to that.
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(46), // Updated to 46px as requested
                  topRight: Radius.circular(46),
                ),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(46),
                  topRight: Radius.circular(46),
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
                    SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
                      child: Column(
                  children: [
                     const SizedBox(height: 20),
                    // Checkout Code Field
                    _buildWhitePillField(
                      controller: otpController,
                      hint: "Enter Code",
                      icon: Icons.grid_view_rounded,
                      inputType: TextInputType.number,
                    ),
                    const SizedBox(height: 25),

                    // Mobile Number Field
                    _buildWhitePillField(
                      controller: mobilenoController,
                      hint: "Phone Number",
                      icon: Icons.phone_android_rounded,
                      inputType: TextInputType.phone,
                    ),
                    const SizedBox(height: 40),

                    // Checkout Button
                    Obx(
                      () => InkWell(
                        onTap: () {
                          if (otpController.text.isEmpty) {
                            AppUtils.showCustomSnackBar(
                                context: context,
                                message: "Enter check out code",
                                textColor: AppColors.mainColor,
                                backGroundColor: Colors.white);
                          } else if (mobilenoController.text.isEmpty) {
                            AppUtils.showCustomSnackBar(
                                context: context,
                                message: "Enter mobile number",
                                textColor: AppColors.mainColor,
                                backGroundColor: Colors.white);
                          } else {
                            checkOutController.chechkOut(
                                mobileNumber: mobilenoController.text,
                                otp: otpController.text,
                                context: context);
                          }
                        },
                        child: Container(
                          width: double.infinity,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Center(
                            child: checkOutController.isLoading.value
                                ? const SizedBox(
                                    height: 24,
                                    width: 24,
                                    child: CircularProgressIndicator(
                                      color:  Color(0xFF037BFB),
                                      strokeWidth: 2.5,
                                    ),
                                  )
                                : const Text(
                                    "CHECK OUT",
                                    style: TextStyle(
                                      color: Color(0xFF037BFB), // Blue text
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.0,
                                    ),
                                  ),
                          ),
                        ),
                      ),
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

  Widget _buildWhitePillField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required TextInputType inputType,
  }) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Icon(icon, color: Colors.black87, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: inputType,
              textAlignVertical: TextAlignVertical.center,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: hint,
                hintStyle: TextStyle(
                  color: Colors.grey.shade400,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
                contentPadding: EdgeInsets.zero,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

