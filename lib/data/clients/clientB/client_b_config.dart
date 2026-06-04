import '../../../core/config/flavor_config.dart';

final Map<String, FlavorConfig> clientBConfigs = {
  'dev': const FlavorConfig(
    appName: 'Client B (Dev)',
    baseUrl: 'https://fakeapi.net',
    logoAsset: 'assets/client_b/logo.png',
    theme: FlavorTheme(
      primaryColorHex: '#0000FF',
      secondaryColorHex: '#FFFF00',
      isDark: true,
    ),
    features: FlavorFeatures(
      hasAnalytics: false,
      hasChatSupport: true,
      hasCryptoTrading: true,
      hasProducts: true,
      hasUsers: false,
      hasOrders: true,
      hasReviews: true,
    ),
    environment: Environment.dev,
  ),
  'preprod': const FlavorConfig(
    appName: 'Client B (Preprod)',
    baseUrl: 'https://fakeapi.net',
    logoAsset: 'assets/client_b/logo.png',
    theme: FlavorTheme(
      primaryColorHex: '#0000FF',
      secondaryColorHex: '#FFFF00',
      isDark: true,
    ),
    features: FlavorFeatures(
      hasAnalytics: false,
      hasChatSupport: true,
      hasCryptoTrading: true,
      hasProducts: true,
      hasUsers: false,
      hasOrders: true,
      hasReviews: true,
    ),
    environment: Environment.preprod,
  ),
  'prod': const FlavorConfig(
    appName: 'Client B',
    baseUrl: 'https://fakeapi.net',
    logoAsset: 'assets/client_b/logo.png',
    theme: FlavorTheme(
      primaryColorHex: '#0000FF',
      secondaryColorHex: '#FFFF00',
      isDark: true,
    ),
    features: FlavorFeatures(
      hasAnalytics: false,
      hasChatSupport: true,
      hasCryptoTrading: true,
      hasProducts: true,
      hasUsers: false,
      hasOrders: true,
      hasReviews: true,
    ),
    environment: Environment.prod,
  ),
};
