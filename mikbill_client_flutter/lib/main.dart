
import 'package:flutter/material.dart';
import 'routeros_api.dart';

void main() => runApp(const MikbillApp());

class MikbillApp extends StatelessWidget {
  const MikbillApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'MikBill Direct', theme: ThemeData(useMaterial3: true), home: const HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final hostCtrl = TextEditingController();
  final userCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final portCtrl = TextEditingController(text: '8729');
  bool useTls = true;
  RouterOSClient? client;
  String status = 'Disconnected';

  Future<void> _connect() async {
    final host = hostCtrl.text.trim();
    final user = userCtrl.text.trim();
    final pass = passCtrl.text.trim();
    final port = int.tryParse(portCtrl.text) ?? 8729;
    if (host.isEmpty || user.isEmpty || pass.isEmpty) return;
    try {
      final c = RouterOSClient(host: host, port: port, username: user, password: pass, tls: useTls);
      await c.connect();
      setState(() {
        client = c;
        status = 'Connected';
      });
    } catch (e) {
      setState(() => status = 'Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MikBill Direct API')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: hostCtrl, decoration: const InputDecoration(labelText: 'Router IP/Host')),
          TextField(controller: portCtrl, decoration: const InputDecoration(labelText: 'Port')),
          TextField(controller: userCtrl, decoration: const InputDecoration(labelText: 'Username')),
          TextField(controller: passCtrl, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
          Row(children: [
            const Text('TLS'),
            Switch(value: useTls, onChanged: (v) => setState(() => useTls = v))
          ]),
          ElevatedButton(onPressed: _connect, child: const Text('Connect')),
          Text('Status: $status'),
        ]),
      ),
    );
  }
}
