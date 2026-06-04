import '../../core/network/dio_client.dart';
import '../models/product.dart';
import '../models/review.dart';

class ReviewRepository {
  final DioClient _dioClient;

  ReviewRepository(this._dioClient);

  Future<PaginatedResponse<Review>> getReviews({
    int page = 1,
    int limit = 20,
    int? productId,
    int? userId,
    int? rating,
  }) async {
    final response = await _dioClient.dio.get(
      '/reviews',
      queryParameters: {
        'page': page,
        'limit': limit,
        if (productId != null) 'productId': productId,
        if (userId != null) 'userId': userId,
        if (rating != null) 'rating': rating,
      },
    );

    final data = (response.data['data'] as List)
        .map((e) => Review.fromJson(e as Map<String, dynamic>))
        .toList();

    return PaginatedResponse(
      data: data,
      pagination: Pagination.fromJson(response.data['pagination'] as Map<String, dynamic>),
    );
  }

  Future<PaginatedResponse<Review>> getProductReviews(int productId) async {
    final response = await _dioClient.dio.get('/products/$productId/reviews');
    final data = (response.data['data'] as List)
        .map((e) => Review.fromJson(e as Map<String, dynamic>))
        .toList();
    return PaginatedResponse(
      data: data,
      pagination: Pagination.fromJson(response.data['pagination'] as Map<String, dynamic>),
    );
  }
}
