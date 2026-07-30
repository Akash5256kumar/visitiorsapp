import 'dart:async';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:visitorapp/Util/app_colors.dart';
import 'package:visitorapp/Util/app_images.dart';
import 'package:visitorapp/Util/app_utils.dart';
import 'package:visitorapp/controllers/add_parents_controller.dart';
import 'package:visitorapp/controllers/departments_controller.dart';
import 'package:visitorapp/controllers/purpose_of_meeting_model.dart';
import 'package:visitorapp/controllers/whom_to_meet_controller.dart';

class ParentsAddScreen extends StatefulWidget {
  const ParentsAddScreen({super.key});

  @override
  State<ParentsAddScreen> createState() => _ParentsAddScreenState();
}

class _ParentsAddScreenState extends State<ParentsAddScreen> {
  final addParentsController = Get.put(AddParentsController());
  final departmentsController = Get.put(DepartmentsController());
  final whomToMeetController = Get.put(WhomToMeetController());
  final purposeOfMeetingController = Get.put(PurposeOfMeetingController());

  Timer? _checkTypingTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      date = formatDate(DateTime.now());
      time = formatTime(DateTime.now());
      setState(() {});
    });
  }

  String formatDate(DateTime dateTime) {
    return DateFormat('yyyy-MM-dd').format(dateTime);
  }

  String formatTime(DateTime dateTime) {
    return DateFormat('HH:mm:ss').format(dateTime);
  }

  String date = "";
  String time = "";

  void reset() {
    addParentsController.reset();
    selectedDepartmentID = null;
    selectedWhomToMeetID = null;
    selectedPurposeID = null;
    date = formatDate(DateTime.now());
    time = formatTime(DateTime.now());
    setState(() {});
  }

  int? selectedDepartmentID;
  int? selectedWhomToMeetID;
  int? selectedPurposeID;

  startTimer() {
    _checkTypingTimer = Timer(const Duration(milliseconds: 600), () {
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
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF27A8C7),
              Color(0xFF037BFB),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Splash Graphic Overlay
            Positioned.fill(
              child: Opacity(
                opacity: 0.1,
                child: Image.asset(
                  AppImages.splashGraphic, // Using the asset requested
                  fit: BoxFit.cover,
                  colorBlendMode: BlendMode.screen,
                ),
              ),
            ),
            
            // Main Content
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const Expanded(
                          child: Text(
                            "PARENT",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1.0,
                            ),
                          ),
                        ),
                        const SizedBox(width: 40), // Balance back button
                      ],
                    ),
                  ),
                  
                  // White Card Content
                  Expanded(
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                      ),
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Camera / Profile Image
                            Center(
                              child: Obx(
                                () => InkWell(
                                  onTap: () => addParentsController.takePhoto(),
                                  child: CircleAvatar(
                                    radius: 45,
                                    backgroundColor: Colors.grey.shade400,
                                    backgroundImage: addParentsController.localSelectedImageFilePath.value.isNotEmpty
                                        ? FileImage(File(addParentsController.localSelectedImageFilePath.value))
                                        : null,
                                    child: addParentsController.localSelectedImageFilePath.value.isEmpty
                                        ? const Icon(Icons.camera_alt_outlined, color: Colors.white, size: 40)
                                        : null,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            
                            // Date Time Row
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _buildDateTimeItem(Icons.access_time, time),
                                Container(height: 15, width: 1.5, color: Colors.grey, margin: const EdgeInsets.symmetric(horizontal: 10)),
                                _buildDateTimeItem(Icons.calendar_today, date),
                              ],
                            ),
                            const SizedBox(height: 20),
                            
                            // Heading
                            const Text(
                              "Enter Information",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF0F2C59), // Dark Navy Blue
                              ),
                            ),
                            const SizedBox(height: 20),

                            // Form Fields
                            _buildField("ADMISSION NUMBER", addParentsController.admissionNumberController, "Admission Number", isAdmissionField: true, inputType: TextInputType.number),
                            _buildField("NAME OF STUDENT", addParentsController.nameController, "Name of student"),
                            _buildField("FATHER'S NAME", addParentsController.fatherNameController, "Father's name"),
                            _buildField("MOTHER'S NAME", addParentsController.motherNameController, "Mother's name"),
                            _buildField("PHONE NUMBER", addParentsController.mobileController, "Mobile Number", inputType: TextInputType.number),
                            _buildField("ADDRESS", addParentsController.addressController, "Address"),
                            _buildField("EMAIL ADDRESS", addParentsController.emailController, "Email (optional)", inputType: TextInputType.emailAddress),
                            
                            // Department Dropdown
                            _buildLabel("SELECT DEPARTMENT"),
                            Obx(() => _buildDropdown(
                                  value: selectedDepartmentID,
                                  items: departmentsController.departmentsList.map((item) {
                                    return DropdownMenuItem<int>(
                                      value: item.id,
                                      child: Text(item.name ?? ""),
                                    );
                                  }).toList(),
                                  onChanged: (val) {
                                    setState(() {
                                      selectedWhomToMeetID = null;
                                      whomToMeetController.whomToMeetList.clear();
                                      selectedDepartmentID = val;
                                    });
                                    if (val != null) whomToMeetController.getWhomToMeetList(val);
                                  },
                                )),
                            const SizedBox(height: 20),

                            // Whom To Meet Dropdown
                            _buildLabel("WHOM TO MEET"),
                            Obx(() => _buildDropdown(
                                  value: selectedWhomToMeetID,
                                  items: whomToMeetController.whomToMeetList.map((item) {
                                    return DropdownMenuItem<int>(
                                      value: item.id,
                                      child: Text(item.ename ?? ""),
                                    );
                                  }).toList(),
                                  onChanged: (val) {
                                    setState(() => selectedWhomToMeetID = val);
                                  },
                                )),
                            const SizedBox(height: 20),

                            // Purpose Dropdown
                            _buildLabel("PURPOSE OF MEET"),
                            Obx(() => _buildDropdown(
                                  value: selectedPurposeID,
                                  items: purposeOfMeetingController.purposeOfMeetingList.map((item) {
                                    return DropdownMenuItem<int>(
                                      value: item.id,
                                      child: Text(item.purposeName ?? ""),
                                    );
                                  }).toList(),
                                  onChanged: (val) {
                                    setState(() => selectedPurposeID = val);
                                  },
                                )),
                            const SizedBox(height: 20),

                            _buildField("NUMBER OF PEOPLE", addParentsController.noOfPeopleController, "Number of people", inputType: TextInputType.number),
                            _buildField("VEHICLE NO.", addParentsController.vehicleNoController, "Vehicle No"),

                            const SizedBox(height: 30),

                            // Add Visitor Button
                            Obx(
                              () => InkWell(
                                onTap: () async {
                                  if (addParentsController.localSelectedImageFilePath.value.isEmpty) {
                                    addParentsController.showMessage(context, "Select Image");
                                  } else if (addParentsController.mobileController.text.isEmpty) {
                                    addParentsController.showMessage(context, "Enter Mobile Number");
                                  } else if (addParentsController.addressController.text.isEmpty) {
                                    addParentsController.showMessage(context, "Enter Address");
                                  } else if (selectedDepartmentID == null) {
                                    addParentsController.showMessage(context, "Select Department");
                                  } else if (selectedWhomToMeetID == null) {
                                    addParentsController.showMessage(context, "Select Whom to Meet");
                                  } else if (selectedPurposeID == null) {
                                    addParentsController.showMessage(context, "Select Purpose");
                                  } else if (addParentsController.noOfPeopleController.text.isEmpty) {
                                    addParentsController.showMessage(context, "Enter No of People");
                                  } else if (addParentsController.fatherNameController.text.isEmpty) {
                                    addParentsController.showMessage(context, "Enter Father Name");
                                  } else if (addParentsController.motherNameController.text.isEmpty) {
                                    addParentsController.showMessage(context, "Enter Mother Name");
                                  } else if (addParentsController.admissionNumberController.text.isEmpty) {
                                    addParentsController.showMessage(context, "Enter Admission Number");
                                  } else if (addParentsController.imagePath.isEmpty) {
                                    addParentsController.showMessage(context, "Please wait for image upload");
                                  } else {
                                    await addParentsController.addParentVisitor(
                                        selectedDepartmentID: selectedDepartmentID.toString(),
                                        selectedWhomToMeetID: selectedWhomToMeetID.toString(),
                                        selectedPurposeID: selectedPurposeID.toString(),
                                        context: context,
                                        name: addParentsController.nameController.text,
                                        mobileno: addParentsController.mobileController.text,
                                        address: addParentsController.addressController.text,
                                        email: addParentsController.emailController.text,
                                        numberOfPeople: addParentsController.noOfPeopleController.text,
                                        vechileno: addParentsController.vehicleNoController.text,
                                        date: date,
                                        time: time);
                                    reset();
                                  }
                                },
                                child: Container(
                                  width: double.infinity,
                                  height: 55,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color(0xFF3AB2C6),
                                        Color(0xFF087EFA),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Center(
                                    child: addParentsController.isAddingParent.value
                                        ? const SizedBox(
                                            height: 24,
                                            width: 24,
                                            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                                          )
                                        : const Text(
                                            "Add Visitor",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 22,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 40),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateTimeItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey.shade600),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 11,
        color: Colors.grey,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller, String hint, {TextInputType inputType = TextInputType.text, bool isAdmissionField = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLabel(label),
          TextField(
            controller: controller,
            keyboardType: inputType,
            onChanged: isAdmissionField ? (value) {
               resetTimer();
            } : null,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Color(0xFF0F2C59),
            ),
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
              hintText: hint,
              hintStyle: TextStyle(color: Colors.grey.shade300, fontSize: 14),
              enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.grey),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: AppColors.mainColor, // Focus color
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown<T>({
    required T? value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
  }) {
    return DropdownButtonHideUnderline(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DropdownButton<T>(
            value: value,
            items: items,
            onChanged: onChanged,
            icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
            isExpanded: true,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Color(0xFF0F2C59),
            ),
            hint: Text(
              "- Select -",
              style: TextStyle(color: Colors.grey.shade400, fontSize: 14),
            ),
          ),
          const Divider(height: 1, color: Colors.grey),
        ],
      ),
    );
  }
}
