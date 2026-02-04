// ignore_for_file: use_build_context_synchronously

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visitorapp/Services/network_service/network_service.dart';
import 'package:visitorapp/Util/app_colors.dart';
import 'package:visitorapp/Util/app_utils.dart';

class CheckOutController extends GetxController{
   RxBool isLoading = false.obs;

  Future<void> chechkOut({required String mobileNumber,required String otp ,required BuildContext context}) async {
    try {
      isLoading(true);

      Map<String, dynamic> data =
          await NetworkService().post("checkout", {"mobileno": mobileNumber,"OTP":otp});
      isLoading(false);
      AppUtils.showCustomSnackBar(
          context: context,
          message: data['message'],
          textColor: AppColors.mainColor,
          backGroundColor: Colors.white);
    } catch (e) {
      isLoading(false);
      if (kDebugMode) {
        print("exception checking out  visitor $e");
      }
      AppUtils.showCustomSnackBar(
          context: context,
          message: e.toString(),
          backGroundColor: Colors.white,
          textColor: AppColors.mainColor);
    }
  }
}