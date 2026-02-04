import 'dart:async';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:visitorapp/Util/app_colors.dart';
import 'package:visitorapp/Util/app_images.dart';
import 'package:visitorapp/Util/app_utils.dart';
import 'package:visitorapp/Util/custom_drop_down.dart';
import 'package:visitorapp/Util/custom_textfield.dart';
import 'package:visitorapp/controllers/add_parents_controller.dart';
import 'package:visitorapp/controllers/departments_controller.dart';
import 'package:visitorapp/controllers/purpose_of_meeting_model.dart';
import 'package:visitorapp/controllers/whom_to_meet_controller.dart';

class ParentsAddScreen extends StatefulWidget {
  const ParentsAddScreen({
    super.key,
  });

  @override
  State<ParentsAddScreen> createState() => _ParentsAddScreenState();
}

class _ParentsAddScreenState extends State<ParentsAddScreen> {
  final addParentsController = Get.put(AddParentsController());
  final departmentsController = Get.put(DepartmentsController());
  final whomToMeetController = Get.put(WhomToMeetController());
  final purposeOfMeetingController = Get.put(PurposeOfMeetingController());
  void showMessage(BuildContext context, String message) {
    AppUtils.showCustomSnackBar(
        context: context,
        message: message,
        textColor: Colors.white,
        backGroundColor: AppColors.mainColor);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      date = formatDate(DateTime.now());
      time = formatTime(DateTime.now());
      setState(() {});
    });
  }

  //final List<String> liststatic = ["One", "Two", "Three", "Four", "Five"];

  String formatDate(DateTime dateTime) {
    return DateFormat('yyyy-MM-dd')
        .format(dateTime); // Format to display only the date
  }

  String formatTime(DateTime dateTime) {
    return DateFormat('HH:mm:ss')
        .format(dateTime); // Format to display only the time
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

  void clearData() {
    date = formatDate(DateTime.now());
    time = formatTime(DateTime.now());
    addParentsController.imagePath("");
    addParentsController.localSelectedImageFilePath("");
  }

  Future<void> _pickTime(
    BuildContext context,
  ) async {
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
      time = DateFormat('HH:mm:ss').format(formattedTime);
    }
    setState(() {});
  }

  int? selectedDepartmentID;
  int? selectedWhomToMeetID;
  int? selectedPurposeID;

  void reset() {
    addParentsController.reset();
    selectedDepartmentID = null;
    selectedWhomToMeetID = null;
    selectedPurposeID = null;
    setState(() {});
  }

  Timer? _checkTypingTimer;

  startTimer() {
    _checkTypingTimer = Timer(const Duration(milliseconds: 600), () {
      //set your desired duration
      //perform your logic here
      //i was calling the method here which checks if the email is available or not
      addParentsController.getParentDatabyAddmissionID(context);
    });
  }

  resetTimer() {
    _checkTypingTimer?.cancel();
    startTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: AppColors.mainColor,
          // Here we take the value from the MyHomePage object that was created by
          // the App.build method, and use it to set our appbar title.
          title: const Text(
            "WELCOME TO SATYYUG DARSHAN VIDYALAYA",
            style: TextStyle(
                color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                const SizedBox(
                  height: 10,
                ),
                Obx(
                  () => InkWell(
                    onTap: () {
                      addParentsController.takePhoto();
                    },
                    child: addParentsController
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
                              File(addParentsController
                                  .localSelectedImageFilePath.value),
                            ),
                          ),
                  ),
                ),

                /// date and time
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                        onPressed: () {
                          _pickDate(
                            context,
                          );
                        },
                        child: Row(
                          children: [
                            const Icon(
                              Icons.calendar_month,
                              color: AppColors.mainColor,
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Text(date),
                          ],
                        )),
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
                            const SizedBox(
                              width: 10,
                            ),
                            Text(time),
                          ],
                        )),
                  ],
                ),

                ///admission number
                CustomTextFiled(
                  onChange: (value) {
                    // if (value.isNotEmpty && value.length > 2) {
                    //   if (kDebugMode) {
                    //     print(value);
                    //   }
                    //   if (kDebugMode) {
                    //     print(addParentsController
                    //         .admissionNumberController.text);
                    //   }
                    //   addParentsController.getParentDatabyAddmissionID(context);
                    // }
                    resetTimer();
                  },
                  inputType: TextInputType.number,
                  controller: addParentsController.admissionNumberController,
                  hintText: "Admission number",
                  prefixWidget: const Icon(
                    Icons.person,
                    color: AppColors.mainColor,
                  ),
                ),
                //// name filed
                CustomTextFiled(
                  controller: addParentsController.nameController,
                  hintText: "Name of student",
                  prefixWidget: const Icon(
                    Icons.person,
                    color: AppColors.mainColor,
                  ),
                ),

                ///Father name
                CustomTextFiled(
                  controller: addParentsController.fatherNameController,
                  hintText: "Father's name",
                  prefixWidget: const Icon(
                    Icons.person,
                    color: AppColors.mainColor,
                  ),
                ),
                CustomTextFiled(
                  controller: addParentsController.motherNameController,
                  hintText: "Mother's name",
                  prefixWidget: const Icon(
                    Icons.person,
                    color: AppColors.mainColor,
                  ),
                ),
                CustomTextFiled(
                  maxLength: 10,
                  inputType: TextInputType.number,
                  controller: addParentsController.mobileController,
                  hintText: "Mobile Number",
                  prefixWidget: const Icon(
                    Icons.person,
                    color: AppColors.mainColor,
                  ),
                ),
                CustomTextFiled(
                  inputType: TextInputType.emailAddress,
                  controller: addParentsController.emailController,
                  hintText: "Email (optional)",
                  prefixWidget: const Icon(
                    Icons.person,
                    color: AppColors.mainColor,
                  ),
                ),
                // CustomTextFiled(
                //   controller: addParentsController.visitorNameController,
                //   hintText: "Visitor Name",
                //   prefixWidget: const Icon(
                //     Icons.person,
                //     color: AppColors.mainColor,
                //   ),
                // ),
                CustomTextFiled(
                  controller: addParentsController.addressController,
                  hintText: "Address",
                  prefixWidget: const Icon(
                    Icons.pin_drop,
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
                  controller: addParentsController.noOfPeopleController,
                  hintText: "Number of people",
                  prefixWidget: const Icon(
                    Icons.people_alt_sharp,
                    color: AppColors.mainColor,
                  ),
                ),
                CustomTextFiled(
                  controller: addParentsController.vehicleNoController,
                  hintText: "Vehicle No",
                  prefixWidget: const Icon(
                    CupertinoIcons.car_detailed,
                    color: AppColors.mainColor,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Obx(
                  () => InkWell(
                    onTap: () async {
                      if (addParentsController
                          .localSelectedImageFilePath.value.isEmpty) {
                        addParentsController.showMessage(
                            context, "selecte image");
                      } else if (addParentsController
                          .mobileController.text.isEmpty) {
                        addParentsController.showMessage(
                            context, "Enter mobile number");
                      } else if (addParentsController
                          .addressController.text.isEmpty) {
                        addParentsController.showMessage(
                            context, "Enter address");
                      } else if (selectedDepartmentID == null) {
                        addParentsController.showMessage(
                            context, "select department");
                      } else if (selectedWhomToMeetID == null) {
                        addParentsController.showMessage(
                            context, "select whome to meet");
                      } else if (selectedPurposeID == null) {
                        addParentsController.showMessage(
                            context, "select purpose of meeting");
                      } else if (addParentsController
                          .noOfPeopleController.text.isEmpty) {
                        addParentsController.showMessage(
                            context, "Enter no of people");
                      } else if (addParentsController
                          .fatherNameController.text.isEmpty) {
                        addParentsController.showMessage(
                            context, "Enter father name");
                      } else if (addParentsController
                          .motherNameController.text.isEmpty) {
                        addParentsController.showMessage(
                            context, "Enter mother name");
                      } else if (addParentsController
                          .admissionNumberController.text.isEmpty) {
                        addParentsController.showMessage(
                            context, "Enter admission number");
                      } else if (addParentsController.imagePath.isEmpty) {
                        addParentsController.showMessage(context,
                            "please wait for the selected image file to be uploaded");
                      } else {
                        await addParentsController.addParentVisitor(
                            selectedDepartmentID:
                                selectedDepartmentID.toString(),
                            selectedWhomToMeetID:
                                selectedWhomToMeetID.toString(),
                            selectedPurposeID: selectedPurposeID.toString(),
                            context: context,
                            name: addParentsController.nameController.text,
                            mobileno:
                                addParentsController.mobileController.text,
                            address:
                                addParentsController.addressController.text,
                            email: addParentsController.emailController.text,
                            numberOfPeople:
                                addParentsController.noOfPeopleController.text,
                            vechileno:
                                addParentsController.vehicleNoController.text,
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
                        child: addParentsController.isAddingParent.value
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
                const SizedBox(
                  height: 40,
                ),
                const Row(),
              ],
            ),
          ),
        ));
  }
}
