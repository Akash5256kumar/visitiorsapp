import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:visitorapp/UI/Checkout.dart';
import 'package:visitorapp/UI/VIP_checkin.dart';
import 'package:visitorapp/UI/add_parent_screen.dart';
import 'package:visitorapp/UI/add_visitor_screen.dart';
import 'package:visitorapp/UI/splash_screen.dart';
import 'package:visitorapp/routes/route_names.dart';


appRoutes() => [
      GetPage(
        name: RouteNames.splashScreen,
        page: () => const SplashScreen(),
      ),
         GetPage(
        name: RouteNames.addVisitor,
        page: () => const AddVisitorScreen(),
      ),
        GetPage(
        name: RouteNames.addParents,
        page: () => const ParentsAddScreen(),
      ),
         GetPage(
        name: RouteNames.addVipVisitor,
        page: () => const VipCheckIn(),
      ),
      GetPage(
        name: RouteNames.checkOut,
        page: () =>  CheckOutScreen(),
      ),
     
    ];

class MyMiddelware extends GetMiddleware {
  @override
  GetPage? onPageCalled(GetPage? page) {
    if (kDebugMode) {
      print(page?.name);
    }
    return super.onPageCalled(page);
  }
}