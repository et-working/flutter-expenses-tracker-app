import 'package:expense_tracker_app/modules/modules.dart';
import 'package:get/get.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() async {
    Get.put<HomeController>(HomeController(), permanent: true);
  }
}
