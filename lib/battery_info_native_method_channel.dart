import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'battery_info_native_platform_interface.dart';

/// An implementation of [BatteryInfoNativePlatform] that uses method channels.
class MethodChannelBatteryInfoNative extends BatteryInfoNativePlatform {
  @visibleForTesting
  final MethodChannel methodChannel = const MethodChannel(
    'battery_info_native',
  );

  /// REQUIRED (default plugin template support)
  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }

  /// Battery info API
  @override
  Future<Map<String, dynamic>> getBatteryInfo() async {
    final Map<dynamic, dynamic>? result = await methodChannel.invokeMethod(
      'getBatteryInfo',
    );

    return Map<String, dynamic>.from(result!);
  }
}
