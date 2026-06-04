class ProductSpecs {
  final String? color;
  final String? weight;
  final String? storage;

  const ProductSpecs({this.color, this.weight, this.storage});

  factory ProductSpecs.fromJson(Map<String, dynamic> json) {
    return ProductSpecs(
      color: json['color'] as String?,
      weight: json['weight'] as String?,
      storage: json['storage'] as String?,
    );
  }
}

class ProductRating {
  final double rate;
  final int count;

  const ProductRating({required this.rate, required this.count});

  factory ProductRating.fromJson(Map<String, dynamic> json) {
    return ProductRating(
      rate: (json['rate'] as num).toDouble(),
      count: json['count'] as int,
    );
  }
}

class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String brand;
  final int stock;
  final String? image;
  final ProductSpecs? specs;
  final ProductRating? rating;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.brand,
    required this.stock,
    this.image,
    this.specs,
    this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      description: json['description'] as String,
      category: json['category'] as String,
      brand: json['brand'] as String,
      stock: json['stock'] as int,
      image: json['image'] as String?,
      specs: json['specs'] != null ? ProductSpecs.fromJson(json['specs']) : null,
      rating: json['rating'] != null ? ProductRating.fromJson(json['rating']) : null,
    );
  }
}

class Pagination {
  final int page;
  final int limit;
  final int total;

  const Pagination({required this.page, required this.limit, required this.total});

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      page: json['page'] as int,
      limit: json['limit'] as int,
      total: json['total'] as int,
    );
  }
}

class PaginatedResponse<T> {
  final List<T> data;
  final Pagination pagination;

  const PaginatedResponse({required this.data, required this.pagination});
}
