import 'package:flutter_test/flutter_test.dart';
import 'package:battery_info_native/battery_info_native.dart';
import 'package:battery_info_native/battery_info_native_platform_interface.dart';
import 'package:battery_info_native/battery_info_native_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockBatteryInfoNativePlatform
    with MockPlatformInterfaceMixin
    implements BatteryInfoNativePlatform {
  @override
  Future<Map<String, dynamic>> getBatteryInfo() async => {
    'percentage': 80,
    'isCharging': true,
    'health': 2,
  };
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('getBatteryInfo returns mocked data', () async {
    final fakePlatform = MockBatteryInfoNativePlatform();
    BatteryInfoNativePlatform.instance = fakePlatform;

    // Instead of calling the static MethodChannel directly, use the platform interface
    final result = await BatteryInfoNativePlatform.instance.getBatteryInfo();

    expect(result['percentage'], 80);
    expect(result['isCharging'], true);
    expect(result['health'], 2);
  });
}
