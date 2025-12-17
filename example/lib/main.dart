import 'package:flutter/material.dart';
import 'package:battery_info_native/battery_info_native.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String batteryText = 'Fetching battery info...';

  @override
  void initState() {
    super.initState();
    loadBatteryInfo();
  }

  Future<void> loadBatteryInfo() async {
    try {
      final batteryInfo = await BatteryInfoNative.getBatteryInfo();

      setState(() {
        batteryText =
            'Battery: ${batteryInfo.percentage}%\n'
            'Charging: ${batteryInfo.isCharging}\n'
            'Health: ${batteryInfo.health}';
      });
    } catch (e) {
      setState(() {
        batteryText = 'Failed to get battery info';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Battery Info Plugin')),
        body: Center(child: Text(batteryText, textAlign: TextAlign.center)),
      ),
    );
  }
}
