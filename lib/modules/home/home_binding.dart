import 'package:expense_tracker_app/modules/modules.dart';
import 'package:get/get.dart';

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get.find<HomeController>();
  }
}
