import '../../core/network/dio_client.dart';
import '../models/order.dart';
import '../models/product.dart';

class OrderRepository {
  final DioClient _dioClient;

  OrderRepository(this._dioClient);

  Future<PaginatedResponse<Order>> getOrders({
    int page = 1,
    int limit = 20,
    String? status,
    int? userId,
  }) async {
    final response = await _dioClient.dio.get(
      '/orders',
      queryParameters: {
        'page': page,
        'limit': limit,
        if (status != null) 'status': status,
        if (userId != null) 'userId': userId,
      },
    );

    final data = (response.data['data'] as List)
        .map((e) => Order.fromJson(e as Map<String, dynamic>))
        .toList();

    return PaginatedResponse(
      data: data,
      pagination: Pagination.fromJson(response.data['pagination'] as Map<String, dynamic>),
    );
  }

  Future<Order> getOrderById(int id) async {
    final response = await _dioClient.dio.get('/orders/$id');
    return Order.fromJson(response.data as Map<String, dynamic>);
  }
}
