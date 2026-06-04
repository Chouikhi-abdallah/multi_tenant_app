import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/product.dart';
import '../../../data/repositories/product_repository.dart';
import '../../../core/widgets/feature_gate.dart';
import '../reviews/reviews_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final int productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final _productRepo = Get.find<ProductRepository>();
  Product? _product;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProduct();
  }

  Future<void> _loadProduct() async {
    setState(() => _isLoading = true);
    try {
      _product = await _productRepo.getProductById(widget.productId);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load product: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_product == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Product')),
        body: const Center(child: Text('Product not found')),
      );
    }

    final p = _product!;

    return Scaffold(
      appBar: AppBar(title: Text(p.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (p.image != null)
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    p.image!,
                    height: 200,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.image, size: 100),
                  ),
                ),
              ),
            const SizedBox(height: 16),
            Text(p.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(
              '\$${p.price.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text('Brand: ${p.brand}', style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(width: 16),
                Text('Category: ${p.category}'),
              ],
            ),
            if (p.rating != null) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber),
                  Text('${p.rating!.rate} (${p.rating!.count} reviews)'),
                ],
              ),
            ],
            const SizedBox(height: 16),
            Text('Description', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(p.description),
            if (p.specs != null) ...[
              const SizedBox(height: 16),
              Text('Specifications', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 4),
              if (p.specs!.color != null) Text('Color: ${p.specs!.color}'),
              if (p.specs!.weight != null) Text('Weight: ${p.specs!.weight}'),
              if (p.specs!.storage != null) Text('Storage: ${p.specs!.storage}'),
            ],
            const SizedBox(height: 16),
            Text('Stock: ${p.stock}', style: Theme.of(context).textTheme.bodyLarge),
            FeatureGate(
              feature: (f) => f.hasReviews,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  Text('Reviews', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 300,
                    child: ReviewsScreen(productId: p.id, isEmbedded: true),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
