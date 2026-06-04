import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/flavor_config.dart';
import '../../../core/network/dio_client.dart';
import '../../../data/models/product.dart';
import '../../../data/repositories/product_repository.dart';
import 'product_detail_screen.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final _productRepo = Get.find<ProductRepository>();
  final _dioClient = Get.find<DioClient>();
  final _searchController = TextEditingController();

  List<Product> _products = [];
  Pagination? _pagination;
  List<String> _categories = [];
  String? _selectedCategory;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      final results = await Future.wait([
        _productRepo.getProducts(
          page: 1,
          limit: 20,
          category: _selectedCategory,
          search: _searchController.text.isEmpty ? null : _searchController.text,
        ),
        _productRepo.getCategories(),
      ]);

      final productsResponse = results[0] as PaginatedResponse<Product>;
      _products = productsResponse.data;
      _pagination = productsResponse.pagination;
      _categories = results[1] as List<String>;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load products: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _testApiCall() async {
    try {
      final response = await _dioClient.dio.get('/products?page=1&limit=5');
      Get.snackbar(
        'API Test Success',
        'Status: ${response.statusCode}, Items: ${(response.data['data'] as List).length}',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar('API Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    }
  }

  @override
  Widget build(BuildContext context) {
    final config = Get.find<FlavorConfig>();

    return Scaffold(
      appBar: AppBar(
        title: Text('${config.appName} - Products'),
        actions: [
          IconButton(icon: const Icon(Icons.science), onPressed: _testApiCall),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: const InputDecoration(
                      hintText: 'Search products...',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                    onSubmitted: (_) => _loadData(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _loadData,
                  child: const Text('Search'),
                ),
              ],
            ),
          ),
          if (_categories.isNotEmpty)
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                children: [
                  FilterChip(
                    label: const Text('All'),
                    selected: _selectedCategory == null,
                    onSelected: (selected) {
                      setState(() => _selectedCategory = null);
                      _loadData();
                    },
                  ),
                  const SizedBox(width: 4),
                  ..._categories.map((cat) => Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: FilterChip(
                          label: Text(cat),
                          selected: _selectedCategory == cat,
                          onSelected: (selected) {
                            setState(() => _selectedCategory = selected ? cat : null);
                            _loadData();
                          },
                        ),
                      )),
                ],
              ),
            ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _products.isEmpty
                    ? const Center(child: Text('No products found'))
                    : ListView.builder(
                        padding: const EdgeInsets.all(8),
                        itemCount: _products.length,
                        itemBuilder: (context, index) {
                          final product = _products[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            child: ListTile(
                              leading: product.image != null
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: Image.network(
                                        product.image!,
                                        width: 50,
                                        height: 50,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) =>
                                            const Icon(Icons.image, size: 50),
                                      ),
                                    )
                                  : const Icon(Icons.shopping_bag, size: 50),
                              title: Text(
                                product.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              subtitle: Text('${product.brand} • ${product.category}'),
                              trailing: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    '\$${product.price.toStringAsFixed(2)}',
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                  if (product.rating != null)
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(Icons.star, size: 14, color: Colors.amber),
                                        Text('${product.rating!.rate}'),
                                      ],
                                    ),
                                ],
                              ),
                              onTap: () {
                                Get.to(() => ProductDetailScreen(productId: product.id));
                              },
                            ),
                          );
                        },
                      ),
          ),
          if (_pagination != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Page ${_pagination!.page} of ${_pagination!.total} products'),
            ),
        ],
      ),
    );
  }
}
