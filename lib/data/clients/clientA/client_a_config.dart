import '../../../core/config/flavor_config.dart';

final Map<String, FlavorConfig> clientAConfigs = {
  'dev': const FlavorConfig(
    appName: 'Client A (Dev)',
    baseUrl: 'https://fakeapi.net',
    logoAsset: 'assets/client_a/logo.png',
    theme: FlavorTheme(
      primaryColorHex: '#FF0000',
      secondaryColorHex: '#00FF00',
    ),
    features: FlavorFeatures(
      hasAnalytics: true,
      hasChatSupport: false,
      hasCryptoTrading: false,
      hasProducts: true,
      hasUsers: true,
      hasOrders: false,
      hasReviews: false,
    ),
    environment: Environment.dev,
  ),
  'preprod': const FlavorConfig(
    appName: 'Client A (Preprod)',
    baseUrl: 'https://fakeapi.net',
    logoAsset: 'assets/client_a/logo.png',
    theme: FlavorTheme(
      primaryColorHex: '#FF0000',
      secondaryColorHex: '#00FF00',
    ),
    features: FlavorFeatures(
      hasAnalytics: true,
      hasChatSupport: false,
      hasCryptoTrading: false,
      hasProducts: true,
      hasUsers: true,
      hasOrders: false,
      hasReviews: false,
    ),
    environment: Environment.preprod,
  ),
  'prod': const FlavorConfig(
    appName: 'Client A',
    baseUrl: 'https://fakeapi.net',
    logoAsset: 'assets/client_a/logo.png',
    theme: FlavorTheme(
      primaryColorHex: '#FF0000',
      secondaryColorHex: '#00FF00',
    ),
    features: FlavorFeatures(
      hasAnalytics: true,
      hasChatSupport: false,
      hasCryptoTrading: false,
      hasProducts: true,
      hasUsers: true,
      hasOrders: false,
      hasReviews: false,
    ),
    environment: Environment.prod,
  ),
};
