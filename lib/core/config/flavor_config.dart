enum Environment { dev, preprod, prod }

class FlavorTheme {
  final String primaryColorHex;
  final String secondaryColorHex;
  final bool isDark;

  const FlavorTheme({
    required this.primaryColorHex,
    required this.secondaryColorHex,
    this.isDark = false,
  });
}

class FlavorFeatures {
  final bool hasAnalytics;
  final bool hasChatSupport;
  final bool hasCryptoTrading;
  final bool hasProducts;
  final bool hasUsers;
  final bool hasOrders;
  final bool hasReviews;

  const FlavorFeatures({
    this.hasAnalytics = false,
    this.hasChatSupport = false,
    this.hasCryptoTrading = false,
    this.hasProducts = false,
    this.hasUsers = false,
    this.hasOrders = false,
    this.hasReviews = false,
  });
}

class FlavorConfig {
  final String appName;
  final String baseUrl;
  final String logoAsset;
  final FlavorTheme theme;
  final FlavorFeatures features;
  final Environment environment;

  const FlavorConfig({
    required this.appName,
    required this.baseUrl,
    required this.logoAsset,
    required this.theme,
    required this.features,
    required this.environment,
  });
}
