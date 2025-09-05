// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/news_controller.dart';
import '../controllers/theme_controller.dart';
import 'search_page.dart';
import 'favorites_page.dart';
import 'detail_page.dart';
import 'notification_page.dart';
import 'account_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final NewsController newsController = Get.put(NewsController());
  final ThemeController themeController = Get.find<ThemeController>();

  int _selectedIndex = 0;

  // helper untuk perbaiki URL
  String fixUrl(String? url) {
    if (url == null) return "";
    if (url.startsWith("http://")) {
      return url.replaceFirst("http://", "https://");
    }
    return url;
  }

  void _onItemTapped(int index) {
    if (index == 2) {
      Get.to(() => FavoritesPage());
    } else if (index == 3) {
      Get.to(() => AccountPage());
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = themeController.isDarkMode.value;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Obx(() {
          if (newsController.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (newsController.errorMessage.isNotEmpty) {
            return Center(child: Text(newsController.errorMessage.value));
          }

          if (newsController.articles.isEmpty) {
            return const Center(child: Text("Tidak ada berita tersedia"));
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== Header =====
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.menu, size: 28, color: isDark ? Colors.white : Colors.black87),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.search, color: isDark ? Colors.white : Colors.black87),
                          onPressed: () => Get.to(() => SearchPage()),
                        ),
                        IconButton(
                          icon: Icon(Icons.notifications_none, color: isDark ? Colors.white : Colors.black87),
                          onPressed: () => Get.to(() => NotificationPage()),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // ===== Konten Scroll =====
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ===== Breaking News =====
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text("Breaking News",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                )),
                            Text("View all",
                                style: TextStyle(fontSize: 14, color: Colors.blue)),
                          ],
                        ),
                      ),

                      SizedBox(
                        height: 230,
                        child: PageView.builder(
                          controller: PageController(viewportFraction: 0.9),
                          itemCount: newsController.articles.length > 5
                              ? 5
                              : newsController.articles.length,
                          itemBuilder: (context, index) {
                            final article = newsController.articles[index];
                            return GestureDetector(
                              onTap: () {
                                Get.to(() => DetailPage(article: article));
                              },
                              child: Container(
                                margin: const EdgeInsets.only(right: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  image: article.urlToImage != null && article.urlToImage!.isNotEmpty
                                      ? DecorationImage(
                                          image: NetworkImage(fixUrl(article.urlToImage)),
                                          fit: BoxFit.cover,
                                        )
                                      : null,
                                  color: Colors.grey[300],
                                ),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    gradient: LinearGradient(
                                      colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Align(
                                      alignment: Alignment.bottomLeft,
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: Colors.blue,
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            child: Text(
                                              article.source ?? "News",
                                              style: const TextStyle(color: Colors.white, fontSize: 12),
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            article.title ?? "",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      // ===== Recommendation =====
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text("Recommendation",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                )),
                            Text("View all",
                                style: TextStyle(fontSize: 14, color: Colors.blue)),
                          ],
                        ),
                      ),

                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: newsController.articles.length,
                        itemBuilder: (context, index) {
                          final article = newsController.articles[index];
                          return GestureDetector(
                            onTap: () {
                              Get.to(() => DetailPage(article: article));
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 16),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: article.urlToImage != null && article.urlToImage!.isNotEmpty
                                        ? Image.network(
                                            fixUrl(article.urlToImage),
                                            width: 100,
                                            height: 80,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Container(
                                                width: 100,
                                                height: 80,
                                                color: Colors.grey[300],
                                                child: const Icon(Icons.image_not_supported, color: Colors.grey, size: 30),
                                              );
                                            },
                                          )
                                        : Container(
                                            width: 100,
                                            height: 80,
                                            color: Colors.grey[300],
                                            child: const Icon(Icons.image_not_supported, color: Colors.grey, size: 30),
                                          ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(article.title ?? "",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                                        const SizedBox(height: 6),
                                        Row(
                                          children: [
                                            const Icon(Icons.person, size: 14, color: Colors.grey),
                                            const SizedBox(width: 4),
                                            Text(article.author ?? "Unknown",
                                                style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                                            const SizedBox(width: 10),
                                            const Icon(Icons.calendar_today, size: 12, color: Colors.grey),
                                            const SizedBox(width: 4),
                                            Text(
                                                (article.publishedAt != null && article.publishedAt!.isNotEmpty)
                                                    ? article.publishedAt!.substring(0, 10)
                                                    : "-",
                                                style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),

      // ===== NavigationBar (Material 3) =====
      bottomNavigationBar: Obx(() {
        final isDark = themeController.isDarkMode.value;
        return NavigationBar(
          backgroundColor: isDark ? Colors.black : Colors.white,
          indicatorColor: Colors.blue.withOpacity(0.15),
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            if (index == 4) {
              // dark mode toggle
              themeController.toggleTheme();
            } else {
              _onItemTapped(index);
            }
          },
          destinations: [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: "Home"),
            NavigationDestination(icon: Icon(Icons.public_outlined), selectedIcon: Icon(Icons.public), label: "Discover"),
            NavigationDestination(icon: Icon(Icons.bookmark_outline), selectedIcon: Icon(Icons.bookmark), label: "Favorite"),
            NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: "Profile"),
            NavigationDestination(
              icon: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
              selectedIcon: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
              label: "Theme",
            ),
          ],
        );
      }),
    );
  }
}
