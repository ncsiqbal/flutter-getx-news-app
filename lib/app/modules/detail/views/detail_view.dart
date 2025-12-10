import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/article_model.dart';

class DetailView extends StatelessWidget {
  DetailView({super.key});

  final Article article = Get.arguments;

  String safeImage(String? url) {
    if (url == null || url.isEmpty) {
      return "https://via.placeholder.com/600x300";
    }
    return url;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _header(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _newsImage(),
                    const SizedBox(height: 16),
                    _title(),
                    const SizedBox(height: 8),
                    _subInfo(),
                    const SizedBox(height: 16),
                    _content(),
                    const SizedBox(height: 24),
                    _openBrowserButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ======================
  /// HEADER
  /// ======================
  Widget _header() {
    return Container(
      height: 55,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.blue,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Get.back(),
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Detail',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _newsImage() {
    return Image.network(
      safeImage(article.urlToImage),
      width: double.infinity,
      height: 200,
      fit: BoxFit.cover,
    );
  }

  Widget _title() {
    return Text(
      article.title ?? '-',
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }

  Widget _subInfo() {
    return Row(
      children: [
        Expanded(child: Text(article.author ?? 'Unknown')),
        Text('', style: TextStyle(color: Colors.grey[600])),
      ],
    );
  }

  Widget _content() {
    return Text(article.content ?? article.description ?? '-');
  }

  Widget _openBrowserButton() {
    return ElevatedButton(
      onPressed: () {
        // Implement URL launch if desired
      },
      child: const Text('Open in browser'),
    );
  }
}
