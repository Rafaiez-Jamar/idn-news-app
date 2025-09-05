import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/news_controller.dart';
import '../models/article.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final NewsController newsController = Get.find<NewsController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Notification"),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          )
        ],
      ),
      body: Obx(() {
        if (newsController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        List<Article> articles = newsController.articles;

        if (articles.isEmpty) {
          return const Center(child: Text("No notifications yet"));
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ARTICLE FOR YOU
            _buildSectionHeader("ARTICLE FOR YOU"),
            ...articles.take(3).map((a) => _buildArticleItem(a)).toList(),

            const SizedBox(height: 20),

            // TODAY
            _buildSectionHeader("TODAY"),
            _buildTodayItem(
              icon: Icons.newspaper,
              color: Colors.red,
              title: "CNN Posts New News",
              subtitle: "From Subscribe",
            ),
            _buildTodayItem(
              icon: Icons.sports_soccer,
              color: Colors.blue,
              title: "Football News",
              subtitle: "From Tag",
            ),
            _buildTodayItem(
              icon: Icons.apple,
              color: Colors.black,
              title: "More About Apple",
              subtitle: "From Tag",
            ),
          ],
        );
      }),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const Text("SEE ALL",
              style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildArticleItem(Article article) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Image.network(article.urlToImage ?? "",
          width: 60, height: 60, fit: BoxFit.cover,
          errorBuilder: (c, e, s) => const Icon(Icons.image)),
      title: Text(article.title ?? "",
          style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(article.publishedAt ?? ""),
      onTap: () {
        // bisa navigasi ke detail_page
      },
    );
  }

  Widget _buildTodayItem({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.1),
        child: Icon(icon, color: color),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.more_vert),
      onTap: () {},
    );
  }
}
