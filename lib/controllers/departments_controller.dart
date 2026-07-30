import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visitorapp/Model/department_model.dart';
import 'package:visitorapp/Services/network_service/network_service.dart';

class DepartmentsController extends GetxController {
  var departmentsList = <DepartmentModel>[].obs;
  var dropdownItems = <DropdownMenuItem<int>>[].obs;

  @override
  void onInit() {
    super.onInit();
    getDepartmentsList();
  }

  void getDepartmentsList() async {
    try {
      Map<String, dynamic> data = await NetworkService().get("getdepartment");
      if (data['data'] != null) {
        departmentsList.value = (data['data'] as List)
            .map((department) => DepartmentModel.fromJson(department))
            .toList();
        dropdownItems.value = departmentsList.map((department) {
          return DropdownMenuItem<int>(
            value: department.id,
            child: Text(department.name ?? ""),
          );
        }).toList();
      }
    } catch (e) {
      if (kDebugMode) {
        print("Exception getting department $e");
      }
    }
  }
}
