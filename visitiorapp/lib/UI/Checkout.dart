import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:visitorapp/UI/VIP_checkin.dart';
import 'package:visitorapp/UI/splash_screen.dart';
import 'package:visitorapp/Util/app_colors.dart';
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
    return Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: AppColors.mainColor,
          centerTitle: true,
          // Here we take the value from the MyHomePage object that was created by
          // the App.build method, and use it to set our appbar title.
          title: const Text(
            "Checkout",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Column(
          children: <Widget>[
            SizedBox(height: 150, width: 150, child: appLogo()),
            const Text('Checkout',
                style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.italic,
                    fontSize: 30,
                    color: Color(0xff242424))),
            const Spacer(),
            InnerTopOvalContainer(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height * 0.55,
              color: AppColors.mainColor,
              child: Column(
                children: <Widget>[
                  const SizedBox(
                    height: 100,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Container(
                          width: MediaQuery.of(context).size.width * 0.5,
                          height: MediaQuery.of(context).size.height / 10,
                          padding: const EdgeInsets.all(10.0),
                          child: TextFormField(
                            controller: otpController,
                            keyboardType: TextInputType.number,
                            autocorrect: true,
                            decoration: const InputDecoration(
                              hintText: ' Checkout Code',
                              prefixIcon: Icon(Icons.dialpad),
                              hintStyle: TextStyle(color: Colors.grey),
                              filled: true,
                              fillColor: Colors.white70,
                              enabledBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12.0)),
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
                      Container(
                          width: MediaQuery.of(context).size.width * 0.5,
                          height: MediaQuery.of(context).size.height / 10,
                          padding: const EdgeInsets.all(10.0),
                          child: TextFormField(
                            controller: mobilenoController,
                            keyboardType: TextInputType.number,
                            autocorrect: true,
                            decoration: const InputDecoration(
                              hintText: 'Mobile No',
                              prefixIcon: Icon(Icons.mobile_screen_share),
                              hintStyle: TextStyle(color: Colors.grey),
                              filled: true,
                              fillColor: Colors.white70,
                              enabledBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12.0)),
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
                          ))
                    ],
                  ),
                  Obx(
                    () => Container(
                      margin: const EdgeInsets.only(
                          top: 20.0, left: 10.0, right: 20.0),
                      width: MediaQuery.of(context).size.width / 2.4,
                      height: MediaQuery.of(context).size.height / 10,
                      // color: Color(0xffFFFFFF),
                      child: ElevatedButton.icon(
                        label: checkOutController.isLoading.value
                            ? const CircularProgressIndicator(
                                color: AppColors.mainColor,
                              )
                            : const Text("Check Out",
                                style: TextStyle(
                                    color: Color(0xff242424), fontSize: 16.0)),
                        icon: checkOutController.isLoading.value
                            ? const SizedBox()
                            : Image.asset(
                                'assets/images/checkout.png',
                                width: 20,
                                height: 20,
                              ),
                        onPressed: () {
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
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ));
  }
}
