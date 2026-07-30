import 'package:flutter/material.dart';
import 'package:visitorapp/Util/app_images.dart';

/// Common widget utilities
class CommonWidgets {
  /// Returns app logo image widget
  static Image appLogo() => Image.asset(AppImages.appLogo);
}

/// Extension for backward compatibility
Image appLogo() => CommonWidgets.appLogo();
