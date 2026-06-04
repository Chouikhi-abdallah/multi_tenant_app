import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../config/flavor_config.dart';

class FeatureGate extends StatelessWidget {
  final bool Function(FlavorFeatures) feature;
  final Widget child;
  final Widget? fallback;

  const FeatureGate({
    super.key,
    required this.feature,
    required this.child,
    this.fallback,
  });

  @override
  Widget build(BuildContext context) {
    final FlavorConfig config = Get.find<FlavorConfig>();
    
    if (feature(config.features)) {
      return child;
    }
    
    return fallback ?? const SizedBox.shrink();
  }
}
