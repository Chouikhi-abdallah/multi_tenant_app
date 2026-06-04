import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/config/flavor_config.dart';
import '../../core/widgets/feature_gate.dart';
import '../orders/orders_screen.dart';
import '../products/products_screen.dart';
import '../reviews/reviews_screen.dart';
import '../users/users_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final config = Get.find<FlavorConfig>();

    return Scaffold(
      appBar: AppBar(
        title: Text(config.appName),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Icon(
                      Icons.business,
                      size: 60,
                      color: Theme.of(context).primaryColor,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Welcome to ${config.appName}',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text('Environment: ${config.environment.name.toUpperCase()}'),
                    const SizedBox(height: 4),
                    Text('Base URL: ${config.baseUrl}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text('Features', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            FeatureGate(
              feature: (f) => f.hasProducts,
              child: _FeatureCard(
                icon: Icons.shopping_bag,
                title: 'Products',
                description: 'Browse and search products',
                onTap: () => Get.to(() => const ProductsScreen()),
              ),
            ),
            FeatureGate(
              feature: (f) => f.hasUsers,
              child: _FeatureCard(
                icon: Icons.people,
                title: 'Users',
                description: 'View user directory',
                onTap: () => Get.to(() => const UsersScreen()),
              ),
            ),
            FeatureGate(
              feature: (f) => f.hasOrders,
              child: _FeatureCard(
                icon: Icons.receipt_long,
                title: 'Orders',
                description: 'Track and manage orders',
                onTap: () => Get.to(() => const OrdersScreen()),
              ),
            ),
            FeatureGate(
              feature: (f) => f.hasReviews,
              child: _FeatureCard(
                icon: Icons.star,
                title: 'Reviews',
                description: 'Read product reviews',
                onTap: () => Get.to(() => const ReviewsScreen()),
              ),
            ),
            const SizedBox(height: 24),
            Text('Tenant Info', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            _InfoRow(label: 'Analytics', value: config.features.hasAnalytics ? 'Enabled' : 'Disabled'),
            _InfoRow(label: 'Chat Support', value: config.features.hasChatSupport ? 'Enabled' : 'Disabled'),
            _InfoRow(label: 'Crypto Trading', value: config.features.hasCryptoTrading ? 'Enabled' : 'Disabled'),
            _InfoRow(label: 'Products', value: config.features.hasProducts ? 'Enabled' : 'Disabled'),
            _InfoRow(label: 'Users', value: config.features.hasUsers ? 'Enabled' : 'Disabled'),
            _InfoRow(label: 'Orders', value: config.features.hasOrders ? 'Enabled' : 'Disabled'),
            _InfoRow(label: 'Reviews', value: config.features.hasReviews ? 'Enabled' : 'Disabled'),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, size: 32),
        title: Text(title),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: TextStyle(
              color: value == 'Enabled' ? Colors.green : Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
