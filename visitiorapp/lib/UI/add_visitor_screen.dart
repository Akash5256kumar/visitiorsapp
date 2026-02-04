import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:visitorapp/Util/app_colors.dart';
import 'package:visitorapp/Util/app_images.dart';
import 'package:visitorapp/Util/custom_drop_down.dart';
import 'package:visitorapp/Util/custom_textfield.dart';
import 'package:visitorapp/controllers/add_visitor_controller.dart';
import 'package:visitorapp/controllers/departments_controller.dart';
import 'package:visitorapp/controllers/purpose_of_meeting_model.dart';
import 'package:visitorapp/controllers/whom_to_meet_controller.dart';

class AddVisitorScreen extends StatefulWidget {
  const AddVisitorScreen({super.key});

  @override
  State<AddVisitorScreen> createState() => _AddVisitorScreenState();
}

class _AddVisitorScreenState extends State<AddVisitorScreen> {
  final addVisitorController = Get.put(AddVisitorController());
  final departmentsController = Get.put(DepartmentsController());
  final whomToMeetController = Get.put(WhomToMeetController());
  final purposeOfMeetingController = Get.put(PurposeOfMeetingController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      date = formatDate(DateTime.now());
      time = formatTime(DateTime.now());
      setState(() {});
    });
  }

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final addressController = TextEditingController();
  final mobileController = TextEditingController();
  final noOfPeopleController = TextEditingController();
  final vehicleNoController = TextEditingController();

  String formatDate(DateTime dateTime) {
    return DateFormat('yyyy-MM-dd').format(dateTime);
  }

  String formatTime(DateTime dateTime) {
    return DateFormat('HH:mm:ss').format(dateTime);
  }

  String date = "";
  String time = "";

  Future<void> _pickDate(BuildContext context) async {
    DateTime today = DateTime.now();
    DateTime firstSelectableDate = today.subtract(const Duration(days: 5));

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: today,
      firstDate: firstSelectableDate,
      lastDate: today,
    );

    if (pickedDate != null) {
      date = formatDate(pickedDate);
      setState(() {});
    }
  }

  Future<void> _pickTime(BuildContext context) async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null) {
      final now = DateTime.now();
      final formattedTime = DateTime(
        now.year,
        now.month,
        now.day,
        pickedTime.hour,
        pickedTime.minute,
      );
      time = formatTime(formattedTime);
      setState(() {});
    }
  }

  void reset() {
    nameController.text = "";
    emailController.text = "";
    addressController.text = "";
    mobileController.text = "";
    noOfPeopleController.text = "";
    vehicleNoController.text = "";
    selectedDepartmentID = null;
    selectedWhomToMeetID = null;
    selectedPurposeID = null;
    date = formatDate(DateTime.now());
    time = formatTime(DateTime.now());
    addVisitorController.imagePath.value = "";
    addVisitorController.localSelectedImageFilePath.value = "";
    setState(() {});
  }

  int? selectedDepartmentID;
  int? selectedWhomToMeetID;
  int? selectedPurposeID;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: AppColors.mainColor,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: const Text(
          "WELCOME TO SATYYUG DARSHAN VIDYALAYA",
          style: TextStyle(color: Colors.white, fontSize: 14),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              const SizedBox(height: 10),
              Obx(
                () => InkWell(
                  onTap: () {
                    addVisitorController.takePhoto();
                  },
                  child: addVisitorController
                          .localSelectedImageFilePath.value.isEmpty
                      ? CircleAvatar(
                          backgroundColor: Colors.grey.withOpacity(0.35),
                          radius: 50,
                          child: Image.asset(
                            "assets/images/camera.png",
                            height: 30,
                            width: 30,
                          ),
                        )
                      : CircleAvatar(
                          backgroundColor: Colors.grey.withOpacity(0.35),
                          radius: 50,
                          backgroundImage: FileImage(
                            File(addVisitorController
                                .localSelectedImageFilePath.value),
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      _pickDate(context);
                    },
                    child: Row(
                      children: [
                        const Icon(
                          Icons.calendar_month,
                          color: AppColors.mainColor,
                        ),
                        const SizedBox(width: 10),
                        Text(date),
                      ],
                    ),
                  ),
                  Container(
                    height: 60,
                    width: 3,
                    color: Colors.grey,
                  ),
                  TextButton(
                    onPressed: () {
                      _pickTime(context);
                    },
                    child: Row(
                      children: [
                        const Icon(
                          Icons.timer_outlined,
                          color: AppColors.mainColor,
                        ),
                        const SizedBox(width: 10),
                        Text(time),
                      ],
                    ),
                  ),
                ],
              ),
              CustomTextFiled(
                maxLength: 10,
                inputType: TextInputType.number,
                controller: mobileController,
                hintText: "Mobile Number",
                prefixWidget: const Icon(
                  Icons.phone_android,
                  color: AppColors.mainColor,
                ),
              ),
              CustomTextFiled(
                inputType: TextInputType.text,
                controller: nameController,
                hintText: "Name",
                prefixWidget: const Icon(
                  Icons.person,
                  color: AppColors.mainColor,
                ),
              ),
              CustomTextFiled(
                inputType: TextInputType.text,
                controller: addressController,
                hintText: "Address",
                prefixWidget: const Icon(
                  Icons.pin_drop,
                  color: AppColors.mainColor,
                ),
              ),
              CustomTextFiled(
                inputType: TextInputType.text,
                controller: emailController,
                hintText: "Email / Vip  (optional)",
                prefixWidget: const Icon(
                  Icons.mail_outline,
                  color: AppColors.mainColor,
                ),
              ),
              Obx(() {
                return CustomDropdown(
                  //key: UniqueKey(),
                  icon: Image.asset(
                    AppImages.department,
                    color: AppColors.mainColor,
                  ),
                  value: selectedDepartmentID,
                  items: departmentsController.departmentsList
                      .map(
                        (department) => DropdownMenuItem<int>(
                          value: department.id,
                          child: Text("  ${department.name}"),
                        ),
                      )
                      .toList(),
                  hintText: '   Select Department',
                  onChanged: (newValue) {
                    print("onchanged: ");
                    selectedWhomToMeetID = null;
                    whomToMeetController.whomToMeetList.clear();
                    selectedDepartmentID = newValue;
                    whomToMeetController.getWhomToMeetList(newValue!);
                  },
                );
              }),
              Obx(() {
                return CustomDropdown(
                  //key: UniqueKey(),
                  icon: Image.asset(
                    AppImages.whomMeet,
                    color: AppColors.mainColor,
                    height: 30,
                    width: 30,
                  ),
                  value: selectedWhomToMeetID,
                  items: whomToMeetController.whomToMeetList
                      .map(
                        (emp) => DropdownMenuItem<int>(
                          value: emp.id,
                          child: Text("  ${emp.ename}"),
                        ),
                      )
                      .toList(),
                  hintText: '   Whom To Meet',
                  onChanged: (newValue) {
                    setState(() {
                      selectedWhomToMeetID = newValue;
                    });
                  },
                );
              }),
              Obx(() {
                return CustomDropdown(
                  //key: UniqueKey(),
                  icon: Image.asset(
                    AppImages.whomMeet,
                    color: AppColors.mainColor,
                    height: 30,
                    width: 30,
                  ),
                  value: selectedPurposeID,
                  items: purposeOfMeetingController.purposeOfMeetingList
                      .map(
                        (purpose) => DropdownMenuItem<int>(
                          value: purpose.id,
                          child: Text("  ${purpose.purposeName}"),
                        ),
                      )
                      .toList(),
                  hintText: '   Purpose Of Metting',
                  onChanged: (newValue) {
                    setState(() {
                      selectedPurposeID = newValue;
                    });
                  },
                );
              }),
              CustomTextFiled(
                inputType: TextInputType.number,
                controller: noOfPeopleController,
                hintText: "Number of people",
                prefixWidget: const Icon(
                  Icons.people_alt_sharp,
                  color: AppColors.mainColor,
                ),
              ),
              CustomTextFiled(
                controller: vehicleNoController,
                hintText: "Vehicle No",
                prefixWidget: const Icon(
                  CupertinoIcons.car_detailed,
                  color: AppColors.mainColor,
                ),
              ),
              const SizedBox(height: 20),
              Obx(
                () => InkWell(
                  onTap: () async {
                    if (addVisitorController
                        .localSelectedImageFilePath.value.isEmpty) {
                      addVisitorController.showMessage(
                          context, "selecte image");
                    } else if (mobileController.text.isEmpty) {
                      addVisitorController.showMessage(
                          context, "Enter mobile number");
                    } else if (addressController.text.isEmpty) {
                      addVisitorController.showMessage(
                          context, "Enter address");
                    } else if (selectedDepartmentID == null) {
                      addVisitorController.showMessage(
                          context, "select department");
                    } else if (selectedWhomToMeetID == null) {
                      addVisitorController.showMessage(
                          context, "select whome to meet");
                    } else if (selectedPurposeID == null) {
                      addVisitorController.showMessage(
                          context, "select purpose of meeting");
                    } else if (noOfPeopleController.text.isEmpty) {
                      addVisitorController.showMessage(
                          context, "Enter no of people");
                    } else if (addVisitorController.imagePath.isEmpty) {
                      addVisitorController.showMessage(context,
                          "please wait for the selected image file to be uploaded");
                    } else {
                      await addVisitorController.addVisitor(
                          selectedDepartmentID: selectedDepartmentID.toString(),
                          selectedWhomToMeetID: selectedWhomToMeetID.toString(),
                          selectedPurposeID: selectedPurposeID.toString(),
                          context: context,
                          name: nameController.text,
                          mobileno: mobileController.text,
                          address: addressController.text,
                          email: emailController.text,
                          numberOfPeople: noOfPeopleController.text,
                          vechileno: vehicleNoController.text,
                          date: date,
                          time: time);
                      reset();
                    }
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.65,
                    height: MediaQuery.of(context).size.height * 0.05,
                    padding: const EdgeInsets.all(10.0),
                    decoration: BoxDecoration(
                      color: AppColors.mainColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: addVisitorController.isAddingVisitor.value
                          ? const SizedBox(
                              height: 30,
                              width: 30,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ))
                          : const Text(
                              "ADD VISITOR",
                              style: TextStyle(
                                  fontSize: 20.0, color: Colors.white),
                            ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              const Row(),
            ],
          ),
        ),
      ),
    );
  }
}
