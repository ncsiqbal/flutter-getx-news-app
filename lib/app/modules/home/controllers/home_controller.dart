import 'package:get/get.dart';
import '../../../data/models/article_model.dart';
import '../../../data/services/news_service.dart';

class HomeController extends GetxController {
  final NewsService newsService;

  HomeController({required this.newsService});

  var articles = <Article>[].obs;
  var isLoading = true.obs;
  var errorMessage = "".obs;

  @override
  void onInit() {
    super.onInit();
    fetchHeadlines();
  }

  Future<void> fetchHeadlines() async {
    try {
      isLoading.value = true;
      errorMessage.value = "";

      final res = await newsService.fetchTopHeadlines();

      articles.assignAll(res);

      if (articles.isEmpty) {
        errorMessage.value = "Tidak ada berita saat ini.";
      }
    } catch (e) {
      errorMessage.value = "Gagal memuat berita: $e";
    } finally {
      isLoading.value = false;
    }
  }

  void openArticle(String? url, String? title) {
    if (url == null || url.isEmpty) {
      Get.snackbar("Error", "URL artikel tidak tersedia");
      return;
    }
    Get.toNamed('/detail', arguments: {'url': url, 'title': title ?? ''});
  }

  Future<void> refresh() async {
    await fetchHeadlines();
  }
}
