// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visitorapp/UI/splash_screen.dart';
import 'package:visitorapp/Util/app_colors.dart';
import 'package:visitorapp/routes/route_config.dart';


void main() {
  runApp( const MyApp(),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.mainColor,
      ),
      home: const SplashScreen(),

      getPages: appRoutes(), // welcome(title: 'Welcome to visitor app'),
    );
  }
}
