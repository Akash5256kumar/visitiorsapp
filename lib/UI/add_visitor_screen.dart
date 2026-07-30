import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:visitorapp/Util/app_colors.dart';
import 'package:visitorapp/Util/app_images.dart';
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
      backgroundColor: Colors.transparent, // Background handled by Container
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
                            "VISITOR",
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
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                        child: Stack(
                          children: [
                             // Background Graphic (Vector 40)
                            Positioned(
                              top: -79.62 * (MediaQuery.of(context).size.width / 414.0),
                              left: -10.85 * (MediaQuery.of(context).size.width / 414.0),
                              child: Opacity(
                                opacity: 1, // 10% opacity as per Figma
                                child: Transform.rotate(
                                  angle: -3.3 * (3.14159 / 180), // -3.3 degrees
                                  child: SizedBox(
                                    width: 453.97 * (MediaQuery.of(context).size.width / 414.0),
                                    height: 450.8 * (MediaQuery.of(context).size.width / 414.0),
                                    child: Image.asset(
                                      AppImages.splashGraphic,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SingleChildScrollView(
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                              child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Camera / Profile Image
                            Center(
                              child: Obx(
                                () => InkWell(
                                  onTap: () => addVisitorController.takePhoto(),
                                  child: CircleAvatar(
                                    radius: 45,
                                    backgroundColor: Colors.grey.shade400,
                                    backgroundImage: addVisitorController.localSelectedImageFilePath.value.isNotEmpty
                                        ? FileImage(File(addVisitorController.localSelectedImageFilePath.value))
                                        : null,
                                    child: addVisitorController.localSelectedImageFilePath.value.isEmpty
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
                            _buildField("NAME", nameController, "Enter Name"),
                            _buildField("ADDRESS", addressController, "Enter Address"),
                            _buildField("PHONE NUMBER", mobileController, "Enter Mobile Number", inputType: TextInputType.phone),
                            _buildField("EMAIL ADDRESS", emailController, "Enter Email Address", inputType: TextInputType.emailAddress),
                            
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

                            _buildField("NUMBER OF PEOPLE", noOfPeopleController, "Enter Number", inputType: TextInputType.number),
                            _buildField("VEHICLE NO.", vehicleNoController, "Enter Vehicle No"),

                            const SizedBox(height: 30),

                            // Add Visitor Button
                            Obx(
                              () => InkWell(
                                onTap: () async {
                                  if (addVisitorController.localSelectedImageFilePath.value.isEmpty) {
                                    addVisitorController.showMessage(context, "Select Image");
                                  } else if (mobileController.text.isEmpty) {
                                    addVisitorController.showMessage(context, "Enter Mobile Number");
                                  } else if (addressController.text.isEmpty) {
                                    addVisitorController.showMessage(context, "Enter Address");
                                  } else if (selectedDepartmentID == null) {
                                    addVisitorController.showMessage(context, "Select Department");
                                  } else if (selectedWhomToMeetID == null) {
                                    addVisitorController.showMessage(context, "Select Whom to Meet");
                                  } else if (selectedPurposeID == null) {
                                    addVisitorController.showMessage(context, "Select Purpose");
                                  } else if (noOfPeopleController.text.isEmpty) {
                                    addVisitorController.showMessage(context, "Enter No of People");
                                  } else if (addVisitorController.imagePath.isEmpty) {
                                    addVisitorController.showMessage(context, "Please wait for image upload");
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
                                    child: addVisitorController.isAddingVisitor.value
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

  Widget _buildField(String label, TextEditingController controller, String hint, {TextInputType inputType = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLabel(label),
          TextField(
            controller: controller,
            keyboardType: inputType,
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
