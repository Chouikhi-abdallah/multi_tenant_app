import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/flavor_config.dart';
import '../../../data/models/product.dart';
import '../../../data/models/user.dart';
import '../../../data/repositories/user_repository.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final _userRepo = Get.find<UserRepository>();
  List<User> _users = [];
  Pagination? _pagination;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    setState(() => _isLoading = true);
    try {
      final response = await _userRepo.getUsers(page: 1, limit: 20);
      _users = response.data;
      _pagination = response.pagination;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load users: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final config = Get.find<FlavorConfig>();

    return Scaffold(
      appBar: AppBar(title: Text('${config.appName} - Users')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _users.isEmpty
              ? const Center(child: Text('No users found'))
              : ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: _users.length,
                  itemBuilder: (context, index) {
                    final user = _users[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                      child: ExpansionTile(
                        leading: CircleAvatar(
                          child: Text(user.name.firstname[0]),
                        ),
                        title: Text('${user.name.firstname} ${user.name.lastname}'),
                        subtitle: Text('@${user.username}'),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Email: ${user.email}'),
                                Text('Phone: ${user.phone}'),
                                const SizedBox(height: 8),
                                Text('Address:', style: Theme.of(context).textTheme.titleSmall),
                                Text(user.address.street),
                                Text('${user.address.city}, ${user.address.zipcode}'),
                                Text(user.address.country),
                                const SizedBox(height: 8),
                                Text('Orders: ${user.orders.length}'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
      bottomNavigationBar: _pagination != null
          ? Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Total: ${_pagination!.total} users'),
            )
          : null,
    );
  }
}
