import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/article_model.dart';
import '../providers/news_provider.dart';

class DetailScreen extends StatelessWidget {
  final Article article;
  const DetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();
    final isFav = provider.favorites.any((a) => a.id == article.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết bài báo'),
        actions: [
          IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : null,
            ),
            onPressed: () {
              context.read<NewsProvider>().toggleFavorite(article);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                      isFav ? 'Đã bỏ yêu thích' : 'Đã thêm vào yêu thích'),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ảnh lớn
            CachedNetworkImage(
              imageUrl: article.imageUrl ?? 'https://picsum.photos/seed/${article.id}/400/200',
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tiêu đề
                  Text(article.title,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),

                  // Ngày đăng
                  Row(
                    children: [
                      const Icon(Icons.calendar_today,
                          size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(article.publishedDate ?? 'Không rõ ngày',
                          style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const Divider(height: 24),

                  // Nội dung đầy đủ
                  Text(article.body,
                      style: const TextStyle(
                          fontSize: 16, height: 1.6)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}