import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:battery_info_native/battery_info_native_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final platform = MethodChannelBatteryInfoNative();
  const channel = MethodChannel('battery_info_native');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          if (call.method == 'getBatteryInfo') {
            return {'percentage': 90, 'isCharging': true, 'health': 2};
          }
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('getBatteryInfo via MethodChannel', () async {
    final result = await platform.getBatteryInfo();
    expect(result['percentage'], 90);
    expect(result['isCharging'], true);
    expect(result['health'], 2);
  });
}
