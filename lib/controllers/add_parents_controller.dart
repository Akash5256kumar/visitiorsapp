// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visitorapp/Services/camera_services.dart';
import 'package:visitorapp/Services/network_service/network_service.dart';
import 'package:visitorapp/Util/app_colors.dart';
import 'package:visitorapp/Util/app_utils.dart';

class AddParentsController extends GetxController {
  final admissionNumberController = TextEditingController();
  final nameController = TextEditingController();
  final fatherNameController = TextEditingController();
  final motherNameController = TextEditingController();
  final mobileController = TextEditingController();
  final visitorNameController = TextEditingController();
  final addressController = TextEditingController();
  final noOfPeopleController = TextEditingController();
  final vehicleNoController = TextEditingController();
  final emailController = TextEditingController();
  String parentID = "";
  ///////
  void reset() {
    admissionNumberController.clear();
    nameController.clear();
    fatherNameController.clear();
    motherNameController.clear();
    mobileController.clear();
    visitorNameController.clear();
    addressController.clear();
    noOfPeopleController.clear();
    vehicleNoController.clear();
    emailController.clear();
    parentID = "";
    imagePath.value = "";
    localSelectedImageFilePath.value = "";
    isUploadingImage(false);
    isAddingParent(false);
  }

  RxString imagePath = "".obs;
  RxString localSelectedImageFilePath = "".obs;
  RxBool isUploadingImage = false.obs;
  RxBool isAddingParent = false.obs;
  final CameraService _cameraService = CameraService();
  ///////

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

  Future<void> addParentVisitor({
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
      isAddingParent(true);
      Map<String, dynamic> body = {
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
        "type": "parent",
        "date": date,
        "time": time,
        "admission_no": admissionNumberController.text,
        "parent_id": parentID,
      };
      var data = await NetworkService().post("addparentvisitor", body);
      isAddingParent(false);
      AppUtils.showCustomSnackBar(
          context: context,
          message: data['message'],
          backGroundColor: AppColors.mainColor,
          textColor: Colors.white);
    } catch (e) {
      isAddingParent(false);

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

  void clearValues() {
    nameController.clear();
    fatherNameController.clear();
    motherNameController.clear();
    mobileController.clear();
    addressController.clear();
    parentID = "";
  }

  void getParentDatabyAddmissionID(BuildContext context) async {
    try {
      var data = await NetworkService().get(
          "parent/${admissionNumberController.text}",
          exceptionalCase: true);
      if (data['success'] == true) {
        nameController.text = data['data']['student_name'];
        fatherNameController.text = data['data']['father_name'];
        motherNameController.text = data['data']['mother_name'];
        mobileController.text = data['data']['mobile_no'];
        addressController.text = data['data']['address'];
        parentID = data['data']['id'].toString();
      } else if (data['success'] == false) {
        clearValues();
        AppUtils.showCustomSnackBar(
            context: context,
            message: data['message'],
            backGroundColor: AppColors.mainColor,
            textColor: Colors.white);
      }
    } catch (e) {
      clearValues();
      if (kDebugMode) {
        print(e.toString());
      }
    }
  }
}
