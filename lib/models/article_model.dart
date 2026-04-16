import 'package:webfeed_plus/webfeed_plus.dart';

class Article {
  final int id;
  final String title;
  final String body;
  final String imageUrl;
  final String publishedDate;
  final String link;
  bool isFavorite;

  Article({
    required this.id,
    required this.title,
    required this.body,
    required this.imageUrl,
    required this.publishedDate,
    required this.link,
    this.isFavorite = false,
  });

  factory Article.fromRss(int index, RssItem item) {
    // Lấy ảnh từ description (VnExpress nhúng ảnh trong HTML)
    String image = _extractImage(item.description ?? '');
    if (image.isEmpty) {
      image = 'https://picsum.photos/seed/$index/400/200';
    }

    return Article(
      id: index,
      title: item.title ?? 'Không có tiêu đề',
      body: _stripHtml(item.description ?? 'Không có nội dung'),
      imageUrl: image,
      publishedDate: _formatDate(item.pubDate),
      link: item.link ?? '',
    );
  }

  // Trích xuất URL ảnh từ thẻ <img> trong HTML
  static String _extractImage(String html) {
    final regex = RegExp(r'<img[^>]+src=[""]([^""]+)["""]', caseSensitive: false);
    final match = regex.firstMatch(html);
    return match?.group(1) ?? '';
  }

  // Xóa thẻ HTML
  static String _stripHtml(String html) {
    return html.replaceAll(RegExp(r'<[^>]*>'), '').trim();
  }

  // Format ngày
  static String _formatDate(DateTime? date) {
    if (date == null) return 'Không rõ ngày';
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  String get description =>
      body.length > 120 ? '${body.substring(0, 120)}...' : body;
}