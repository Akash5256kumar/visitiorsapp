// ignore_for_file: use_build_context_synchronously, no_leading_underscores_for_local_identifiers

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:visitorapp/Util/app_urls.dart';

class CameraService {
  Future<String?> uploadFile(File file) async {
    
    final url = Uri.parse('${AppUrls.baseURL}uploadimage');
    try {
      var request = http.MultipartRequest('POST', url);
      request.files
          .add(await http.MultipartFile.fromPath('profile_image', file.path));

      var response = await request.send();

      if (response.statusCode == 200 || response.statusCode == 201) {
        final respStr = await response.stream.bytesToString();
        var data = jsonDecode(respStr);
        return data['data'];
      } else {
        if (kDebugMode) {
          print('Failed to upload file. Status code: ${response.statusCode}');
        }
        return null;
      }
    } catch (e) {
      if (kDebugMode) {
        print('Exception caught: $e');
      }
      return null;
    }
  }

  Future<File?> pickImageFromCamera() async {
    try {
      final ImagePicker _picker = ImagePicker();
      final XFile? pickedFile =
          await _picker.pickImage(source: ImageSource.camera);
      if (pickedFile != null) {
        return File(pickedFile.path);
      } else {
        if (kDebugMode) {
          print('No image selected.');
        }
        return null;
      }
    } catch (e) {
      if (kDebugMode) {
        print('Exception caught while picking image: $e');
      }
      return null;
    }
  }
}
