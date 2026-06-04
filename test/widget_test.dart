// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.


import 'package:flutter_test/flutter_test.dart';
import 'package:multi_tenant_app/main.dart';
import 'package:multi_tenant_app/core/config/client_registry.dart';
import 'package:multi_tenant_app/core/config/flavor_config.dart';
import 'package:multi_tenant_app/core/network/dio_client.dart';
import 'package:get/get.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    final config = ClientRegistry.resolveConfig('clientA', 'dev');
    Get.put<FlavorConfig>(config, permanent: true);
    Get.put<DioClient>(DioClient(config), permanent: true);
    await tester.pumpWidget(MyApp(config: config));

    // Verify that our app renders
    expect(find.text('Welcome to Client A (Dev)'), findsOneWidget);
  });
}
