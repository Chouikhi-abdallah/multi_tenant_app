class OrderProduct {
  final int productId;
  final int quantity;

  const OrderProduct({required this.productId, required this.quantity});

  factory OrderProduct.fromJson(Map<String, dynamic> json) {
    return OrderProduct(
      productId: json['productId'] as int,
      quantity: json['quantity'] as int,
    );
  }
}

class Order {
  final int id;
  final int userId;
  final List<OrderProduct> products;
  final double totalAmount;
  final String status;
  final String orderDate;
  final String? deliveryDate;

  const Order({
    required this.id,
    required this.userId,
    required this.products,
    required this.totalAmount,
    required this.status,
    required this.orderDate,
    this.deliveryDate,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as int,
      userId: json['userId'] as int,
      products: (json['products'] as List)
          .map((e) => OrderProduct.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      status: json['status'] as String,
      orderDate: json['orderDate'] as String,
      deliveryDate: json['deliveryDate'] as String?,
    );
  }
}
