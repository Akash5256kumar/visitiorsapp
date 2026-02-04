// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visitorapp/Services/camera_services.dart';
import 'package:visitorapp/Services/network_service/network_service.dart';
import 'package:visitorapp/Util/app_colors.dart';
import 'package:visitorapp/Util/app_utils.dart';

class AddVisitorController extends GetxController {
  RxString imagePath = "".obs;
  RxString localSelectedImageFilePath = "".obs;

  RxBool isUploadingImage = false.obs;
  RxBool isAddingVisitor = false.obs;

  final CameraService _cameraService = CameraService();

  void takePhoto() async {
    isUploadingImage(true);
    File? file = await _cameraService.pickImageFromCamera();
    if (file == null) return;
    localSelectedImageFilePath.value = file.path;
    var image = await _cameraService.uploadFile(file);
    imagePath.value = image ?? "";
    isUploadingImage(false);
  }

  void showMessage(BuildContext context, String message) {
    AppUtils.showCustomSnackBar(
        context: context,
        message: message,
        textColor: Colors.white,
        backGroundColor: AppColors.mainColor);
  }

  Future<void> addVisitor({
    required BuildContext context,
    required String name,
    required String mobileno,
    required String address,
    required String email,
    required String numberOfPeople,
    required String vechileno,
    required String date,
    required String time,
    required String selectedDepartmentID,
    required String selectedWhomToMeetID,
    required String selectedPurposeID,
  }) async {
    try {
      isAddingVisitor(true);
      var data = await NetworkService().post("addvisitor", {
        "name": name,
        "mobileno": mobileno,
        "address": address,
        "email": email,
        "whom_meet": selectedWhomToMeetID,
        "purpose": selectedPurposeID,
        "status": "Check_in",
        "department": selectedDepartmentID,
        "no_people": numberOfPeople,
        "profile_image": imagePath.value,
        "vechile_no": vechileno,
        "type": "visitor",
        "date": date,
        "time": time,
      });
      isAddingVisitor(false);
      AppUtils.showCustomSnackBar(
          context: context,
          message: data['message'],
          textColor: Colors.white,
          backGroundColor: AppColors.mainColor);
    } catch (e) {
      isAddingVisitor(false);

      if (kDebugMode) {
        print("exception: adding visitor $e ");
      }
      AppUtils.showCustomSnackBar(
          context: context,
          message: e.toString(),
          backGroundColor: AppColors.mainColor,
          textColor: Colors.white);
    }
  }
}
