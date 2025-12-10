import 'package:get/get.dart';

// import '../modules/splash/bindings/splash_binding.dart';
// import '../modules/splash/views/splash_view.dart';
import '../modules/dashboard/bindings/dashboard_binding.dart';
import '../modules/dashboard/views/dashboard_view.dart';

import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';

import '../modules/detail/views/webview_view.dart';
import '../modules/news/news_view.dart';
import '../modules/profile/profile_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.LOGIN;

  static final routes = [
    GetPage(
      name: Routes.DASHBOARD,
      page: () => DashboardView(),
      binding: DashboardBinding(),
    ),

    GetPage(
      name: Routes.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(name: Routes.HOME, page: () => HomeView(), binding: HomeBinding()),
    GetPage(name: Routes.NEWS, page: () => NewsView()),
    GetPage(name: Routes.PROFILE, page: () => ProfileView()),
    GetPage(name: Routes.DETAIL, page: () => WebviewView()),
  ];
}
