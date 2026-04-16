import 'package:flutter/material.dart';
import '../models/article_model.dart';
import '../services/news_service.dart';


class NewsProvider extends ChangeNotifier {
  final NewsService _service = NewsService();

  List<Article> _articles = [];
  List<Article> _favorites = [];
  String _searchQuery = '';
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  List<Article> get articles => _articles;
  List<Article> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<Article> get searchResults {
    if (_searchQuery.isEmpty) return _articles;
    return _articles
        .where((a) =>
        a.title.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  // Load danh sách bài báo
  Future<void> fetchArticles() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _articles = await _service.fetchArticles();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Toggle yêu thích
  void toggleFavorite(Article article) {
    article.isFavorite = !article.isFavorite;
    if (article.isFavorite) {
      _favorites.add(article);
    } else {
      _favorites.removeWhere((a) => a.id == article.id);
    }
    notifyListeners();
  }

  // Tìm kiếm
  void search(String query) {
    _searchQuery = query;
    notifyListeners();
  }
}