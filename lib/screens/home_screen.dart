// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import '../model/article.dart';
import '../services/news_api.dart'; 
import 'detail_screen.dart'; 

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required String title});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Giả định news_api được khai báo
  late Future<List<Article>> _futureArticles;

  @override
  void initState() {
    super.initState();
    _futureArticles = news_api.fetchArticles(); 
  }

  // ⭐️ THAY ĐỔI: MÀU CHỦ ĐẠO MỚI (Đỏ Cam - Terracotta) ⭐️
  final Color primaryOrange = const Color(0xFFD84315); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Nền trắng
      backgroundColor: Colors.white, 
      appBar: AppBar(
        // Màu App Bar đỏ cam
        backgroundColor: primaryOrange, 
        foregroundColor: Colors.white, 
        elevation: 4, // Có đổ bóng nhẹ
        
        title: const Text(
          ' Tin Tức ', // Tiêu đề mới
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 22)
        ),
        
        actions: [
          IconButton(
            // Icon tìm kiếm mới
            icon: const Icon(Icons.search_rounded), 
            color: Colors.white, 
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Chức năng Tìm kiếm chưa được triển khai.')),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: FutureBuilder<List<Article>>(
        future: _futureArticles,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator(color: primaryOrange));
          } else if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text('Lỗi tải dữ liệu: ${snapshot.error}', textAlign: TextAlign.center, style: const TextStyle(color: Colors.red, fontSize: 16)),
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Không tìm thấy bài viết nào.'));
          } else {
            final articles = snapshot.data!;
            return ListView.builder( 
              itemCount: articles.length,
              itemBuilder: (context, index) {
                final article = articles[index];
                return OrangeArticleListItem(article: article, primaryColor: primaryOrange); // Sử dụng widget mới
              },
            );
          }
        },
      ),
    );
  }
}

// -----------------------------------------------------------
// WIDGET ARTICLE LIST ITEM MỚI (LIGHT MODE - MÀU ĐỎ CAM)
// -----------------------------------------------------------

class OrangeArticleListItem extends StatelessWidget {
  final Article article;
  final Color primaryColor;

  const OrangeArticleListItem({required this.article, required this.primaryColor, super.key});

  @override
  Widget build(BuildContext context) {
    String sourceAndDate = 'Nguồn: ${article.sourceName ?? 'N/A'}';
    if (article.publishedAt != null) {
      sourceAndDate += ' | ${article.publishedAt!.substring(0, 10)}'; 
    }

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(article: article),
          ),
        );
      },
      child: Container( // Thay Card bằng Container có đường viền và bo góc rõ rệt
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200, width: 1),
          boxShadow: [ // Đổ bóng nhẹ nhàng
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ⭐️ ẢNH NHỎ VÀ BO GÓC MẠNH BÊN TRÁI ⭐️
              if (article.urlToImage != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(8), 
                  child: Image.network(
                    article.urlToImage!,
                    height: 90, 
                    width: 90,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 90,
                      width: 90,
                      color: Colors.grey[200],
                      child: const Center(
                        child: Icon(Icons.broken_image, color: Colors.grey, size: 30),
                      ),
                    ),
                  ),
                ),
              const SizedBox(width: 16),
              
              // Nội dung
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      article.title ?? 'Không có tiêu đề',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      article.description ?? 'Đang cập nhật nội dung mô tả...',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Thông tin Nguồn/Ngày (Màu đỏ cam)
                    Text(
                      sourceAndDate,
                      style: TextStyle(
                        fontSize: 12,
                        color: primaryColor, // Màu đỏ cam
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}