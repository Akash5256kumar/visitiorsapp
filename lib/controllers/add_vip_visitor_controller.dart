// ignore_for_file: use_build_context_synchronously

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visitorapp/Services/network_service/network_service.dart';
import 'package:visitorapp/Util/app_colors.dart';
import 'package:visitorapp/Util/app_utils.dart';

class VipVisitorController extends GetxController {
  RxBool isAddingVipVisitor = false.obs;

  Future<void> addVipVisitor(String uniqeNumber, BuildContext context) async {
    try {
      isAddingVipVisitor(true);

      Map<String, dynamic> data =
          await NetworkService().post("showvip", {"uniqu": uniqeNumber});
      isAddingVipVisitor(false);
      AppUtils.showCustomSnackBar(
          context: context,
          message: data['message'],
          textColor: AppColors.mainColor,
          backGroundColor: Colors.white);
    } catch (e) {
      isAddingVipVisitor(false);
      if (kDebugMode) {
        print("exception adding vip visitor $e");
      }
      AppUtils.showCustomSnackBar(
          context: context,
          message: e.toString(),
          backGroundColor: Colors.white,
          textColor: AppColors.mainColor);
    }
  }
}
