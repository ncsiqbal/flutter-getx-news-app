import 'package:get/get.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    print("🔥 SplashController ON READY");

    Future.delayed(Duration(seconds: 2), () {
      print("➡ Pindah ke LOGIN");
      Get.offAllNamed('/login');
    });
  }
}
