import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visitorapp/Model/purpose_of_meeting_model.dart';
import 'package:visitorapp/Model/whom_to_meet_model.dart';
import 'package:visitorapp/Services/network_service/network_service.dart';

class PurposeOfMeetingController extends GetxController {
  var purposeOfMeetingList = <PurposeOfMeetingModel>[].obs;
  var dropdownItems = <DropdownMenuItem<int>>[].obs;



  @override
  void onInit() {
    super.onInit();
    getPurposeOfMeetingList();
  }



  void getPurposeOfMeetingList() async {
    try {
      Map<String, dynamic> data = await NetworkService().post("getpurpose", {});
      if (data['data'] != null) {
        purposeOfMeetingList.value = (data['data'] as List)
            .map((purpose) => PurposeOfMeetingModel.fromJson(purpose))
            .toList();
        dropdownItems.value = purposeOfMeetingList.map((purpose) {
          return DropdownMenuItem<int>(
            value: purpose.id,
            child: Text(purpose.purposeName ?? ""),
          );
        }).toList();
      }
    } catch (e) {
      if (kDebugMode) {
        print("Exception getting purpose of meeting list $e");
      }
    }
  }
}
