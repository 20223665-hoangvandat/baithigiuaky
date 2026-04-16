import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import '../widgets/news_card.dart';
import 'detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<NewsProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Danh sách yêu thích')),
      body: provider.favorites.isEmpty
          ? const Center(
        child: Text(
          'Chưa có bài viết nào trong danh sách yêu thích',
          style: TextStyle(fontSize: 16),
        ),
      )
          : ListView.builder(
        itemCount: provider.favorites.length,
        itemBuilder: (context, index) {
          final news = provider.favorites[index];
          return NewsCard(
            news: news,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailScreen(news: news),
              ),
            ),
          );
        },
      ),
    );
  }
}