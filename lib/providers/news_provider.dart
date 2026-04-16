import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../services/api_service.dart';

class NewsProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<News> _newsList = [];
  List<News> _filteredNews = [];
  List<News> _favorites = [];
  bool _isLoading = false;
  String _error = '';

  List<News> get newsList => _filteredNews.isEmpty ? _newsList : _filteredNews;
  List<News> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> fetchNews() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _newsList = await _apiService.fetchNews();
      _filteredNews = [];
      _error = '';
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void searchNews(String query) {
    if (query.isEmpty) {
      _filteredNews = [];
    } else {
      _filteredNews = _newsList
          .where((news) =>
          news.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  void toggleFavorite(News news) {
    if (_favorites.any((f) => f.id == news.id)) {
      _favorites.removeWhere((f) => f.id == news.id);
    } else {
      _favorites.add(news);
    }
    notifyListeners();
  }

  bool isFavorite(int id) {
    return _favorites.any((f) => f.id == id);
  }
}