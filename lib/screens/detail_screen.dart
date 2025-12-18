// lib/screens/detail_screen.dart

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; 
import '../model/article.dart';

class DetailScreen extends StatelessWidget {
  final Article article;

  const DetailScreen({required this.article, super.key});
  
  final Color primaryOrange = const Color(0xFFD84315); // Màu Đỏ Cam

  // Hàm MỞ URL thực tế (Giữ nguyên)
  Future<void> _launchUrl(BuildContext context) async {
    final String? urlString = article.url;

    if (urlString == null || urlString.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lỗi: Không tìm thấy URL của bài viết này.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    
    final Uri url = Uri.parse(urlString);

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Không thể mở liên kết: $urlString'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // ⭐️ THAY ĐỔI: Hàm tiện ích hiển thị trường thông tin (Dạng ListTile đơn giản)
  Widget _buildInfoTile({required IconData icon, required String label, required String? value, bool isUrl = false, required BuildContext context}) {
    if (value == null || value.isEmpty) {
      return const SizedBox.shrink(); 
    }
    
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 0),
      leading: Icon(icon, color: primaryOrange.withOpacity(0.8), size: 22),
      title: Text(
        label,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: Colors.grey[700],
          fontSize: 14,
        ),
      ),
      subtitle: isUrl
          ? InkWell(
              onTap: () => _launchUrl(context),
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.blue, 
                  decoration: TextDecoration.underline,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            )
          : Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
    );
  }


  @override
  Widget build(BuildContext context) {
    // Định dạng ngày
    String formattedDate = article.publishedAt != null && article.publishedAt!.length >= 10
        ? article.publishedAt!.substring(0, 10) 
        : 'N/A';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        // Màu App Bar đỏ cam
        backgroundColor: primaryOrange, 
        foregroundColor: Colors.white,
        elevation: 4,
        
        title: Text(
          article.title ?? 'Chi Tiết Bài Viết',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        
        actions: [
          if (article.url != null)
            IconButton(
              icon: const Icon(Icons.open_in_new), // Icon mới
              color: Colors.white,
              onPressed: () => _launchUrl(context), 
              tooltip: 'Mở bài viết gốc trên trình duyệt',
            ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ⭐️ ẢNH LỀ ĐẦY PHÍA TRÊN ⭐️
            if (article.urlToImage != null)
              SizedBox(
                width: double.infinity,
                height: 250, 
                child: Image.network(
                  article.urlToImage!,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey[300],
                    child: const Center(
                      child: Icon(Icons.image_not_supported, color: Colors.grey, size: 70),
                    ),
                  ),
                ),
              ),
            
            Padding(
              padding: const EdgeInsets.all(20.0), 
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tiêu đề Lớn (trong body)
                  Text(
                    article.title ?? 'Không có tiêu đề',
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.black87),
                  ),
                  const SizedBox(height: 12),
                  
                  // ⭐️ THÔNG TIN TÓM TẮT DẠNG TAG/CHIP ⭐️
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 4.0,
                    children: [
                      Chip(
                        label: Text(article.author ?? 'Vô danh', style: const TextStyle(fontSize: 13, color: Colors.black87)),
                        backgroundColor: Colors.grey[100],
                        avatar: const Icon(Icons.person_outline, color: Colors.black54, size: 18),
                        side: BorderSide.none,
                      ),
                      Chip(
                        label: Text(article.sourceName ?? 'N/A', style: const TextStyle(fontSize: 13, color: Colors.white)),
                        backgroundColor: primaryOrange, // Màu đỏ cam
                        avatar: const Icon(Icons.rss_feed, color: Colors.white, size: 18),
                        side: BorderSide.none,
                      ),
                      Chip(
                        label: Text(formattedDate, style: const TextStyle(fontSize: 13, color: Colors.black87)),
                        backgroundColor: Colors.grey[100],
                        avatar: const Icon(Icons.access_time, color: Colors.black54, size: 18),
                        side: BorderSide.none,
                      ),
                    ],
                  ),
                  
                  const Divider(height: 30, thickness: 1, color: Colors.grey),
                  
                  // Mô tả Ngắn
                  if (article.description != null && article.description!.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          article.description!,
                          style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.black54),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  
                  // Nội dung Chính
                  Text(
                    'NỘI DUNG CHÍNH',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryOrange),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    article.content ?? 'Nội dung đang được cập nhật.',
                    style: const TextStyle(fontSize: 16, height: 1.6, color: Colors.black87),
                  ),
                  
                  const Divider(height: 30, thickness: 1, color: Colors.grey),
                  
                  // ⭐️ THÔNG TIN KỸ THUẬT DÙNG LISTTILE MỚI ⭐️
                  Text(
                    'THÔNG TIN BỔ SUNG',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: primaryOrange),
                  ),
                  const SizedBox(height: 10),

                  _buildInfoTile(icon: Icons.person_outline, label: 'Tác giả', value: article.author, context: context),
                  _buildInfoTile(icon: Icons.vpn_key_outlined, label: 'ID Nguồn', value: article.sourceId, context: context),
                  _buildInfoTile(icon: Icons.link, label: 'Đường dẫn Gốc (URL)', value: article.url, isUrl: true, context: context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}