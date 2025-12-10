import 'package:get/get.dart';
import '../../../data/services/news_service.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NewsService());
    Get.lazyPut(() => HomeController(newsService: Get.find()));
  }
}
