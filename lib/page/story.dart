class Story {
  final String title;
  final String author;
  final String content;
  final String imageUrl;
  final String categories;

  Story({
    required this.title,
    required this.author,
    required this.content,
    required this.imageUrl,
    required this.categories,
  });

  // Mengonversi dari Map ke Story
  factory Story.fromJson(Map<String, dynamic> json) {
    return Story(
      title: json['title'],
      author: json['author'],
      content: json['content'],
      imageUrl: json['imageUrl'],
      categories: json['categories'],
    );
  }

  // Mengonversi dari Story ke Map
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'author': author,
      'content': content,
      'imageUrl': imageUrl,
      'categories': categories,
    };
  }
}
