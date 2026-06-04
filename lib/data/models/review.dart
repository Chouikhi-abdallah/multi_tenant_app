class Review {
  final int id;
  final int productId;
  final int userId;
  final int rating;
  final String title;
  final String content;
  final String date;

  const Review({
    required this.id,
    required this.productId,
    required this.userId,
    required this.rating,
    required this.title,
    required this.content,
    required this.date,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'] as int,
      productId: json['productId'] as int,
      userId: json['userId'] as int,
      rating: json['rating'] as int,
      title: json['title'] as String,
      content: json['content'] as String,
      date: json['date'] as String,
    );
  }
}
