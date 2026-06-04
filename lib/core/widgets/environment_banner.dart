import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../config/flavor_config.dart';

class EnvironmentBanner extends StatelessWidget {
  final Widget child;

  const EnvironmentBanner({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final FlavorConfig config = Get.find<FlavorConfig>();

    if (config.environment == Environment.prod) {
      return child;
    }

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Banner(
        message: config.environment.name.toUpperCase(),
        location: BannerLocation.topStart,
        color: config.environment == Environment.dev ? Colors.red : Colors.orange,
        child: child,
      ),
    );
  }
}
