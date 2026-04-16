import 'package:http/http.dart' as http;
import 'package:webfeed_plus/webfeed_plus.dart';
import '../models/article_model.dart';

class NewsService {
  static const String rssUrl =
      'https://vnexpress.net/rss/tin-moi-nhat.rss';

  Future<List<Article>> fetchArticles() async {
    try {
      final response = await http.get(
        Uri.parse(rssUrl),
        headers: {'User-Agent': 'Mozilla/5.0'},
      );

      if (response.statusCode == 200) {
        final feed = RssFeed.parse(response.body);
        if (feed.items == null || feed.items!.isEmpty) {
          throw Exception('Không có dữ liệu');
        }
        return feed.items!
            .asMap()
            .entries
            .map((entry) => Article.fromRss(entry.key, entry.value))
            .toList();
      } else {
        throw Exception('Lỗi server: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Không thể kết nối: $e');
    }
  }
}