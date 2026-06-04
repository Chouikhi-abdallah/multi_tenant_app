import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/product.dart';
import '../../../data/models/review.dart';
import '../../../data/repositories/review_repository.dart';

class ReviewsScreen extends StatefulWidget {
  final int? productId;
  final bool isEmbedded;

  const ReviewsScreen({super.key, this.productId, this.isEmbedded = false});

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> {
  final _reviewRepo = Get.find<ReviewRepository>();
  List<Review> _reviews = [];
  Pagination? _pagination;
  bool _isLoading = true;
  int? _selectedRating;

  @override
  void initState() {
    super.initState();
    _loadReviews();
  }

  Future<void> _loadReviews() async {
    setState(() => _isLoading = true);
    try {
      final response = widget.productId != null
          ? await _reviewRepo.getProductReviews(widget.productId!)
          : await _reviewRepo.getReviews(
              page: 1,
              limit: 20,
              rating: _selectedRating,
            );
      _reviews = response.data;
      _pagination = response.pagination;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load reviews: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = _isLoading
        ? const Center(child: CircularProgressIndicator())
        : _reviews.isEmpty
            ? const Center(child: Text('No reviews found'))
            : ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: _reviews.length,
                itemBuilder: (context, index) {
                  final review = _reviews[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                review.title,
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                              Row(
                                children: List.generate(5, (i) {
                                  return Icon(
                                    Icons.star,
                                    size: 16,
                                    color: i < review.rating ? Colors.amber : Colors.grey,
                                  );
                                }),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(review.content),
                          const SizedBox(height: 8),
                          Text(
                            'User #${review.userId} • ${review.date}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );

    if (widget.isEmbedded) {
      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [1, 2, 3, 4, 5, null].map((rating) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: FilterChip(
                  label: Text(rating == null ? 'All' : '$rating'),
                  selected: _selectedRating == rating,
                  onSelected: (_) {
                    setState(() => _selectedRating = rating);
                    _loadReviews();
                  },
                ),
              );
            }).toList(),
          ),
          Expanded(child: content),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Reviews')),
      body: Column(
        children: [
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: [1, 2, 3, 4, 5, null].map((rating) {
                return Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: FilterChip(
                    label: Text(rating == null ? 'All' : '$rating Star'),
                    selected: _selectedRating == rating,
                    onSelected: (_) {
                      setState(() => _selectedRating = rating);
                      _loadReviews();
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(child: content),
          if (_pagination != null)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Total: ${_pagination!.total} reviews'),
            ),
        ],
      ),
    );
  }
}
