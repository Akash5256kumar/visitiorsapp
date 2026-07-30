// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:visitorapp/Util/app_colors.dart';
import 'package:visitorapp/Util/app_images.dart';
import 'package:visitorapp/Util/app_utils.dart';
import 'package:visitorapp/controllers/add_vip_visitor_controller.dart';

class VipCheckIn extends StatefulWidget {
  const VipCheckIn({super.key, this.title});

  final String? title;

  @override
  State<VipCheckIn> createState() => _VipCheckInState();
}

class _VipCheckInState extends State<VipCheckIn> {
  final vipController = TextEditingController();
  final vipVisitorController = Get.put(VipVisitorController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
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
          "VIP VISITOR",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Top Illustration Area
          Expanded(
            flex: 4,
            child: Container(
              color: Colors.white,
              width: double.infinity,
              padding: const EdgeInsets.only(top: 50), // Adjusted padding
              child: Center(
                child: SizedBox(
                   width: double.infinity,
                   child: SvgPicture.asset(
                      AppImages.vipSvg,
                      fit: BoxFit.fitWidth,
                      alignment: Alignment.topCenter, // Align top to show face
                   ),
                ),
              ),
            ),
          ),

          // Bottom Blue Card Area
          Expanded(
            flex: 6,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF3AB2C6), Color(0xFF087EFA)], 
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(46),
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
                      top: -79.62 * (MediaQuery.of(context).size.width / 414.0),
                      left: -10.85 * (MediaQuery.of(context).size.width / 414.0),
                      child: Opacity(
                        opacity: 1, // 10% opacity as per Figma
                        child: Transform.rotate(
                          angle: -3.3 * (3.14159 / 180), // -3.3 degrees
                          child: SizedBox(
                            width: 453.97 * (MediaQuery.of(context).size.width / 414.0),
                            height: 450.8 * (MediaQuery.of(context).size.width / 414.0),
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
                     
                     const Text(
                        "Enter VIP Code",
                         style: TextStyle(
                           fontSize: 22,
                           fontWeight: FontWeight.bold,
                           color: Colors.white,
                           letterSpacing: 1.0,
                         ),
                     ),
                     const SizedBox(height: 30),

                    // VIP Code Field
                    _buildWhitePillField(
                      controller: vipController,
                      hint: "Enter Code",
                      icon: Icons.dialpad,
                      inputType: TextInputType.number,
                    ),
                    const SizedBox(height: 40),

                    // Check In Button
                    Obx(
                      () => InkWell(
                        onTap: () {
                          if (vipController.text.isEmpty) {
                            AppUtils.showCustomSnackBar(
                                context: context,
                                message: "Please enter a VIP number",
                                backGroundColor: Colors.white, 
                                textColor: AppColors.mainColor);
                          } else {
                            vipVisitorController.addVipVisitor(
                                vipController.text, context);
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
                            child: vipVisitorController.isAddingVipVisitor.value
                                ? const SizedBox(
                                    height: 24,
                                    width: 24,
                                    child: CircularProgressIndicator(
                                      color:  Color(0xFF037BFB),
                                      strokeWidth: 2.5,
                                    ),
                                  )
                                : const Text(
                                    "Check In",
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
