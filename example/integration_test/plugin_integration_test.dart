import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:battery_info_native/battery_info_native.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('getBatteryInfo test', (WidgetTester tester) async {
    final batteryInfo = await BatteryInfoNative.getBatteryInfo();

    expect(batteryInfo.percentage, isNotNull);
    expect(batteryInfo.percentage, greaterThanOrEqualTo(0));
    expect(batteryInfo.percentage, lessThanOrEqualTo(100));

    expect(batteryInfo.isCharging, isNotNull);
    expect(batteryInfo.health, isNotNull);
  });
}
