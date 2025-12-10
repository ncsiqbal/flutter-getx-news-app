import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Berita Hari Ini')),
      body: Obx(() {
        // Loading
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        // Error
        if (controller.errorMessage.value.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }

        // Empty
        if (controller.articles.isEmpty) {
          return Center(child: Text('Belum ada berita.'));
        }

        // List berita
        return ListView.builder(
          itemCount: controller.articles.length,
          itemBuilder: (context, index) {
            final item = controller.articles[index];
            return ListTile(
              leading: (item.urlToImage?.isNotEmpty ?? false)
                  ? Image.network(
                      item.urlToImage!,
                      width: 80,
                      fit: BoxFit.cover,
                    )
                  : null,
              title: Text(item.title ?? 'Tanpa Judul'),
              subtitle: Text(item.description ?? 'Tanpa Deskripsi'),
              onTap: () => controller.openArticle(item.url, item.title),
            );
          },
        );
      }),
    );
  }
}
