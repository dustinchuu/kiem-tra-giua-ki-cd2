import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import '../widgets/article_card.dart';
import 'detail_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Load dữ liệu lần đầu
    Future.microtask(() =>
        context.read<NewsProvider>().fetchArticles());
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('📰 Tin Tức'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const FavoritesScreen())),
          )
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Tìm kiếm bài báo...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
                filled: true,
              ),
              onChanged: provider.search,
            ),
          ),

          // Nội dung chính
          Expanded(child: _buildBody(provider)),
        ],
      ),
    );
  }

  Widget _buildBody(NewsProvider provider) {
    // Đang tải
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // Lỗi
    if (provider.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.wifi_off, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(provider.errorMessage!,
                textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.read<NewsProvider>().fetchArticles(),
              child: const Text('Thử lại'),
            ),
          ],
        ),
      );
    }

    // Danh sách bài báo với Pull-to-refresh
    return RefreshIndicator(
      onRefresh: () => context.read<NewsProvider>().fetchArticles(),
      child: ListView.builder(
        itemCount: provider.searchResults.length,
        itemBuilder: (context, index) {
          final article = provider.searchResults[index];
          return ArticleCard(
            article: article,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => DetailScreen(article: article)),
            ),
          );
        },
      ),
    );
  }
}