import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';

// Import halaman lain
import '../../news/news_view.dart';
import '../../profile/profile_view.dart';

// Import widget dashboard kamu
import '../widgets/pie_card.dart';
import '../widgets/trouble_area_card.dart';
import '../widgets/usage_bar_card.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        backgroundColor: Color(0xFFF2F4F7),

        // =======================
        //       BOTTOM NAV
        // =======================
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.tabIndex.value,
          onTap: controller.changeTabIndex,
          selectedItemColor: Color(0xFF4A90E2),
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard),
              label: "Dashboard",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.article), label: "News"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),

        // =======================
        //        BODY / PAGE
        // =======================
        body: IndexedStack(
          index: controller.tabIndex.value,
          children: [
            // ========= DASHBOARD PAGE =========
            SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Dashboard",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 20),

                    PieCard(),
                    SizedBox(height: 16),

                    TroubleAreaCard(),
                    SizedBox(height: 16),

                    UsageBarCard(),
                  ],
                ),
              ),
            ),

            // ========= NEWS PAGE =========
            NewsView(),

            // ========= PROFILE PAGE =========
            ProfileView(),
          ],
        ),
      );
    });
  }
}
