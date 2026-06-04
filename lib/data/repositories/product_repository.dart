import '../../core/network/dio_client.dart';
import '../models/product.dart';

class ProductRepository {
  final DioClient _dioClient;

  ProductRepository(this._dioClient);

  Future<PaginatedResponse<Product>> getProducts({
    int page = 1,
    int limit = 20,
    String? category,
    String? search,
  }) async {
    final response = await _dioClient.dio.get(
      '/products',
      queryParameters: {
        'page': page,
        'limit': limit,
        if (category != null) 'category': category,
        if (search != null) 'search': search,
      },
    );

    final data = (response.data['data'] as List)
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();

    return PaginatedResponse(
      data: data,
      pagination: Pagination.fromJson(response.data['pagination'] as Map<String, dynamic>),
    );
  }

  Future<Product> getProductById(int id) async {
    final response = await _dioClient.dio.get('/products/$id');
    return Product.fromJson(response.data as Map<String, dynamic>);
  }

  Future<List<String>> getCategories() async {
    final response = await _dioClient.dio.get('/products/categories');
    return (response.data as List).map((e) => e as String).toList();
  }

  Future<PaginatedResponse<Product>> getProductsByCategory(String category) async {
    final response = await _dioClient.dio.get('/products/category/$category');
    final data = (response.data['data'] as List)
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();
    return PaginatedResponse(
      data: data,
      pagination: Pagination.fromJson(response.data['pagination'] as Map<String, dynamic>),
    );
  }
}
