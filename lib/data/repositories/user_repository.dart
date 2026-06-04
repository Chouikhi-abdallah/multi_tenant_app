import '../../core/network/dio_client.dart';
import '../models/product.dart';
import '../models/user.dart';

class UserRepository {
  final DioClient _dioClient;

  UserRepository(this._dioClient);

  Future<PaginatedResponse<User>> getUsers({int page = 1, int limit = 20}) async {
    final response = await _dioClient.dio.get(
      '/users',
      queryParameters: {'page': page, 'limit': limit},
    );

    final data = (response.data['data'] as List)
        .map((e) => User.fromJson(e as Map<String, dynamic>))
        .toList();

    return PaginatedResponse(
      data: data,
      pagination: Pagination.fromJson(response.data['pagination'] as Map<String, dynamic>),
    );
  }

  Future<User> getUserById(int id) async {
    final response = await _dioClient.dio.get('/users/$id');
    return User.fromJson(response.data as Map<String, dynamic>);
  }
}
