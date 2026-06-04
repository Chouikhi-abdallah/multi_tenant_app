import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/config/client_registry.dart';
import 'core/config/flavor_config.dart';
import 'core/network/dio_client.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/environment_banner.dart';
import 'data/repositories/order_repository.dart';
import 'data/repositories/product_repository.dart';
import 'data/repositories/review_repository.dart';
import 'data/repositories/user_repository.dart';
import 'features/home/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  const String clientName = String.fromEnvironment('CLIENT', defaultValue: 'clientA');
  const String envName = String.fromEnvironment('ENV', defaultValue: 'dev');

  final FlavorConfig config = ClientRegistry.resolveConfig(clientName, envName);

  _setupDependencies(config);

  runApp(MyApp(config: config));
}

void _setupDependencies(FlavorConfig config) {
  Get.put<FlavorConfig>(config, permanent: true);
  Get.put<DioClient>(DioClient(config), permanent: true);
  Get.put<ProductRepository>(ProductRepository(Get.find<DioClient>()), permanent: true);
  Get.put<UserRepository>(UserRepository(Get.find<DioClient>()), permanent: true);
  Get.put<OrderRepository>(OrderRepository(Get.find<DioClient>()), permanent: true);
  Get.put<ReviewRepository>(ReviewRepository(Get.find<DioClient>()), permanent: true);
}

class MyApp extends StatelessWidget {
  final FlavorConfig config;

  const MyApp({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: config.appName,
      theme: AppTheme.fromFlavor(config),
      debugShowCheckedModeBanner: false,
      home: const EnvironmentBanner(
        child: HomeScreen(),
      ),
    );
  }
}
