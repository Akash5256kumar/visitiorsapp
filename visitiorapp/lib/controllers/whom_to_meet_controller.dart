import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visitorapp/Model/whom_to_meet_model.dart';
import 'package:visitorapp/Services/network_service/network_service.dart';

class WhomToMeetController extends GetxController {
  var whomToMeetList = <WhomToMeetModel>[].obs;
  var dropdownItems = <DropdownMenuItem<int>>[].obs;

  void getWhomToMeetList(int departmentID) async {
    try {
      Map<String, dynamic> data = await NetworkService()
          .post("showemp", {"department": departmentID});
      if (data['data'] != null) {
        whomToMeetList.value = (data['data'] as List)
            .map((emp) => WhomToMeetModel.fromJson(emp))
            .toList();
        dropdownItems.value = whomToMeetList.map((emp) {
          return DropdownMenuItem<int>(
            value: emp.id,
            child: Text(emp.ename ?? ""),
          );
        }).toList();
      }
    } catch (e) {
      if (kDebugMode) {
        print("Exception getting whomToMett $e");
      }
    }
  }
}
