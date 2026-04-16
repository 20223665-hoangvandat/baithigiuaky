class News {
  final int id;
  final String title;
  final String description; // tóm tắt
  final String content;     // nội dung đầy đủ
  final String imageUrl;
  final String publishedAt;

  News({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.publishedAt,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    final body = json['body'] as String;
    return News(
      id: json['id'],
      title: json['title'],
      description: body.length > 150
          ? '${body.substring(0, 150)}...'
          : body,
      content: body,
      imageUrl: 'https://picsum.photos/id/${json['id']}/800/600',
      publishedAt: DateTime.now()
          .subtract(Duration(days: json['id'] % 30))
          .toString()
          .split(' ')[0],
    );
  }
}