import 'package:get/get.dart';

class DashboardController extends GetxController {
  var tabIndex = 0.obs; // 0 = Dashboard, 1 = News, 2 = Profile

  void changeTabIndex(int index) {
    tabIndex.value = index;
  }
}
