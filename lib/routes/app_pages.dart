import 'package:expense_tracker_app/modules/modules.dart';
import 'package:expense_tracker_app/routes/routes.dart';
import 'package:get/get.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: Routes.HOME,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.ADD_EXPENSE,
      page: () => const AddExpensesScreen(),
      binding: AddExpensesBinding(),
    ),
  ];
}
