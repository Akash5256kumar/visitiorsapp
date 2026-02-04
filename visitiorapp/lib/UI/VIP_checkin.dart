// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visitorapp/UI/splash_screen.dart';
import 'package:visitorapp/Util/app_colors.dart';
import 'package:visitorapp/Util/app_images.dart';
import 'package:visitorapp/Util/app_utils.dart';
import 'package:visitorapp/Util/common_widgets.dart';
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
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: AppColors.mainColor,
          centerTitle: true,
          // Here we take the value from the MyHomePage object that was created by
          // the App.build method, and use it to set our appbar title.
          title: const Text(
            "VIP Visitor",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        body: Column(
          children: <Widget>[
            SizedBox(height: 150, width: 150, child: appLogo()),
            Container(
                height: 150,
                width: double.infinity,
                decoration: const BoxDecoration(
                    // color: Colors.black,

                    image: DecorationImage(
                        image: AssetImage(AppImages.vipReception))),
                child: const Stack(
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Text('VIP Visitor',
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 30,
                              color: Color(0xff242424),
                              fontStyle: FontStyle.italic)),
                    ),
                  ],
                )),
            const Spacer(),
            InnerTopOvalContainer(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height * 0.45,
              color: AppColors.mainColor,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                      // margin: const EdgeInsets.only( left: 10.0, right: 20.0),
                      width: MediaQuery.of(context).size.width * 0.5,
                      height: MediaQuery.of(context).size.height * 0.1,
                      padding: const EdgeInsets.all(10.0),
                      child: TextFormField(
                        controller: vipController,
                        keyboardType: TextInputType.number,
                        autocorrect: true,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                        cursorColor: Colors.white,
                        decoration: const InputDecoration(
                          
                          hintText: 'Enter VIP ',

                          prefixIcon: Icon(
                            Icons.dialpad,
                            color: Colors.white,
                          ),
                          hintStyle: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20),
                          filled: false,
                          // fillColor: Colors.white70,
                          enabledBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(20.0)),
                            borderSide:
                                BorderSide(color: Colors.white, width: 2),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(10.0)),
                            borderSide:
                                BorderSide(color: Colors.white, width: 2),
                          ),
                        ),
                      )),
                  Obx(()=>
                     Container(
                      margin: const EdgeInsets.only(
                          top: 20.0, left: 10.0, right: 20.0),
                      width: MediaQuery.of(context).size.width / 2.4,
                      height: MediaQuery.of(context).size.height / 10,
                      // color: const Color(0xffFFFFFF),
                      child: ElevatedButton.icon(
                        label: vipVisitorController.isAddingVipVisitor.value  ? const CircularProgressIndicator(color: AppColors.mainColor,): const Text("Check In",
                            style: TextStyle(
                                color: Color(0xff242424), fontSize: 16.0)),
                        icon: vipVisitorController.isAddingVipVisitor.value  ? const SizedBox() :Image.asset(
                          'assets/images/checkout.png',
                          width: 20,
                          height: 20,
                        ),
                        onPressed: () {
                          if (vipController.text.isEmpty) {
                            AppUtils.showCustomSnackBar(
                               context: context,message:  "Please enter a VIP number",backGroundColor: Colors.white,textColor: AppColors.mainColor);
                          } else {
                            vipVisitorController.addVipVisitor(
                                vipController.text, context);
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 70,
                  )
                ],
              ),
            )
          ],
        ));
  }
}

class InnerTopOvalContainer extends StatelessWidget {
  final double height;
  final double width;
  final Color color;
  final Widget child;

  const InnerTopOvalContainer({
    super.key,
    required this.height,
    required this.width,
    required this.color,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: InnerTopOvalClipper(),
      child: Container(
        height: height,
        width: width,
        color: color,
        child: child,
      ),
    );
  }
}

class InnerTopOvalClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, size.height);
    path.lineTo(0, 50);
    path.quadraticBezierTo(
      size.width / 2,
      -50,
      size.width,
      50,
    );
    path.lineTo(size.width, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
