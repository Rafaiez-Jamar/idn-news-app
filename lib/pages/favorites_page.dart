import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/news_controller.dart';
import '../widgets/news_card.dart';

class FavoritesPage extends StatelessWidget {
  final NewsController controller = Get.find<NewsController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Berita Favorit'),
        actions: [
          Obx(
            () => controller.favoriteArticles.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear_all),
                    tooltip: "Hapus semua favorit",
                    onPressed: () => _showClearAllDialog(),
                  )
                : const SizedBox(),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.favoriteArticles.isEmpty) {
          // ✅ Tampilan kalau masih kosong
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.favorite_border, size: 64, color: Colors.grey),
                const SizedBox(height: 16),
                const Text(
                  'Belum ada berita favorit',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                Text(
                  'Tambahkan berita ke favorit dengan menekan ikon hati di artikel',
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        // ✅ Tampilan daftar berita favorit
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.favoriteArticles.length,
          itemBuilder: (context, index) {
            final article = controller.favoriteArticles[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: NewsCard(
                article: article,
                showFavoriteButton: true, // bisa di-unfavorite langsung
              ),
            );
          },
        );
      }),
    );
  }

  void _showClearAllDialog() {
    Get.dialog(
      AlertDialog(
        title: const Text('Hapus Semua Favorit'),
        content: const Text(
          'Apakah Anda yakin ingin menghapus semua berita favorit?',
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Batal')),
          TextButton(
            onPressed: () {
              controller.favoriteArticles.clear(); // ✅ clear semua favorit
              Get.back();
              Get.snackbar(
                'Favorit',
                'Semua berita favorit telah dihapus',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
