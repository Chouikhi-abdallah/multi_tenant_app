import '../../data/clients/clientA/client_a_config.dart';
import '../../data/clients/clientB/client_b_config.dart';
import 'flavor_config.dart';

class ClientRegistry {
  static final Map<String, Map<String, FlavorConfig>> _configs = {
    'clientA': clientAConfigs,
    'clientB': clientBConfigs,
    // Add new clients here
  };

  static FlavorConfig resolveConfig(String client, String env) {
    if (!_configs.containsKey(client)) {
      throw Exception('Client $client not found in registry');
    }
    
    final clientEnvs = _configs[client]!;
    if (!clientEnvs.containsKey(env)) {
      throw Exception('Environment $env not found for client $client');
    }
    
    return clientEnvs[env]!;
  }
}
