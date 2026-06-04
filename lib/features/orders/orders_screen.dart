import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/flavor_config.dart';
import '../../../data/models/order.dart';
import '../../../data/models/product.dart';
import '../../../data/repositories/order_repository.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final _orderRepo = Get.find<OrderRepository>();
  List<Order> _orders = [];
  Pagination? _pagination;
  bool _isLoading = true;
  String? _selectedStatus;

  final _statuses = ['all', 'delivered', 'pending', 'shipped', 'cancelled'];

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    setState(() => _isLoading = true);
    try {
      final response = await _orderRepo.getOrders(
        page: 1,
        limit: 20,
        status: _selectedStatus != 'all' ? _selectedStatus : null,
      );
      _orders = response.data;
      _pagination = response.pagination;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load orders: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'delivered':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'shipped':
        return Colors.blue;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final config = Get.find<FlavorConfig>();

    return Scaffold(
      appBar: AppBar(title: Text('${config.appName} - Orders')),
      body: Column(
        children: [
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              children: _statuses.map((status) {
                return Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: FilterChip(
                    label: Text(status[0].toUpperCase() + status.substring(1)),
                    selected: _selectedStatus == status || (_selectedStatus == null && status == 'all'),
                    onSelected: (_) {
                      setState(() => _selectedStatus = status == 'all' ? null : status);
                      _loadOrders();
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _orders.isEmpty
                    ? const Center(child: Text('No orders found'))
                    : ListView.builder(
                        padding: const EdgeInsets.all(8),
                        itemCount: _orders.length,
                        itemBuilder: (context, index) {
                          final order = _orders[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            child: ExpansionTile(
                              title: Text('Order #${order.id}'),
                              subtitle: Text(order.orderDate),
                              trailing: Chip(
                                label: Text(
                                  order.status,
                                  style: const TextStyle(color: Colors.white, fontSize: 12),
                                ),
                                backgroundColor: _getStatusColor(order.status),
                              ),
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Total: \$${order.totalAmount.toStringAsFixed(2)}',
                                        style: Theme.of(context).textTheme.titleMedium,
                                      ),
                                      Text('User ID: ${order.userId}'),
                                      if (order.deliveryDate != null)
                                        Text('Delivered: ${order.deliveryDate}'),
                                      const SizedBox(height: 8),
                                      Text('Products:', style: Theme.of(context).textTheme.titleSmall),
                                      ...order.products.map((p) =>
                                          Text('- Product #${p.productId} x${p.quantity}')),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
          ),
          if (_pagination != null)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Total: ${_pagination!.total} orders'),
            ),
        ],
      ),
    );
  }
}
