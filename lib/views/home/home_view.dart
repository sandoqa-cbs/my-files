import 'package:flutter/material.dart';
import 'package:sunmi_scanner/sunmi_scanner.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  String scannedValue = '';
  void _setScannedValue(String value) {
    setState(() {
      scannedValue = value;
    });
  }

@override
  void initState() {
    super.initState();
    SunmiScanner.onBarcodeScanned().listen((event) {
      print('Scanned Value: $event');

      _setScannedValue(event);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home View'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Scanned Value: $scannedValue'),

            ElevatedButton(
              onPressed: () {
                SunmiScanner.scan();
              },
              child: const Text('Start Scan'),
            ),
          ],
        ),
      ),
    );
  }
}