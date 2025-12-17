import 'dart:async';
import 'package:flutter/services.dart';

class BatteryInfoNative {
  static const MethodChannel _channel = MethodChannel('battery_info_native');

  static Future<BatteryInfo> getBatteryInfo() async {
    final Map<dynamic, dynamic> result = await _channel.invokeMethod(
      'getBatteryInfo',
    );

    return BatteryInfo(
      percentage: result['percentage'],
      isCharging: result['isCharging'],
      health: result['health'],
    );
  }
}

class BatteryInfo {
  final int percentage;
  final bool isCharging;
  final int health;

  BatteryInfo({
    required this.percentage,
    required this.isCharging,
    required this.health,
  });

  @override
  String toString() =>
      'BatteryInfo(percentage: $percentage, charging: $isCharging, health: $health)';
}
