import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'battery_info_native_method_channel.dart';

abstract class BatteryInfoNativePlatform extends PlatformInterface {
  /// Constructs a BatteryInfoNativePlatform.
  BatteryInfoNativePlatform() : super(token: _token);

  static final Object _token = Object();

  static BatteryInfoNativePlatform _instance = MethodChannelBatteryInfoNative();

  /// The default instance of [BatteryInfoNativePlatform].
  static BatteryInfoNativePlatform get instance => _instance;

  /// Platform implementations should set this with their own class
  static set instance(BatteryInfoNativePlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Get battery information from native platform
  Future<Map<String, dynamic>> getBatteryInfo() {
    throw UnimplementedError('getBatteryInfo() has not been implemented.');
  }
}
