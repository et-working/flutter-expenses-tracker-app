import 'package:expense_tracker_app/modules/modules.dart';
import 'package:get/get.dart';

class AddExpensesBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddExpenseController>(() => AddExpenseController());
    Get.find<HomeController>();
  }
}
