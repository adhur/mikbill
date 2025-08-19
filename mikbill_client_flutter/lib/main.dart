
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() => runApp(const MikbillApp());

class MikbillApp extends StatelessWidget {
  const MikbillApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MikBill Client',
      theme: ThemeData(useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MikBill Client')),
      body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('Welcome to MikBill (demo)'), 
        const SizedBox(height:12),
        FilledButton(onPressed: (){}, child: const Text('Check PPPoE Status (API)')),
        const SizedBox(height:12),
        FilledButton(onPressed: (){}, child: const Text('Open Payment (WebView)')),
      ])),
    );
  }
}
