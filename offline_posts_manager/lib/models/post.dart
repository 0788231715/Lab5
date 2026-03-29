class Post {
  final int? id;
  final String title;
  final String content;
  final String author;
  final String createdAt;

  const Post({
    this.id,
    required this.title,
    required this.content,
    required this.author,
    required this.createdAt,
  });

  /// Convert Post object to Map for SQLite insertion/update.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'author': author,
      'created_at': createdAt,
    };
  }

  /// Create Post object from SQLite query result.
  factory Post.fromMap(Map<String, dynamic> map) {
    return Post(
      id: map['id'] as int?,
      title: map['title']?.toString() ?? '',
      content: map['content']?.toString() ?? '',
      author: map['author']?.toString() ?? '',
      createdAt: map['created_at']?.toString() ?? '',
    );
  }

  /// Create a modified copy of a post.
  Post copyWith({
    int? id,
    String? title,
    String? content,
    String? author,
    String? createdAt,
  }) {
    return Post(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      author: author ?? this.author,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
