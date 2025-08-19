
import 'dart:async';
import 'dart:convert';
import 'dart:io';

class RouterOSClient {
  final String host;
  final int port;
  final String username;
  final String password;
  final bool tls;

  Socket? _socket;
  SecureSocket? _secureSocket;

  RouterOSClient({required this.host, this.port = 8729, required this.username, required this.password, this.tls = true});

  Future<void> connect() async {
    if (tls) {
      _secureSocket = await SecureSocket.connect(host, port, timeout: const Duration(seconds: 10));
      await _login(_secureSocket!);
    } else {
      _socket = await Socket.connect(host, port, timeout: const Duration(seconds: 10));
      await _login(_socket!);
    }
  }

  Future<void> _login(Socket sock) async {
    final req = ['/login', '=name=$username', '=password=$password'];
    await sendCommand(req);
  }

  Future<List<String>> sendCommand(List<String> sentences) async {
    final sock = _secureSocket ?? _socket;
    if (sock == null) throw Exception('Not connected');
    final completer = Completer<List<String>>();
    final data = <int>[];
    sock.listen((chunk) {
      data.addAll(chunk);
      if (utf8.decode(data).contains('!done')) {
        completer.complete([utf8.decode(data)]);
      }
    });
    for (var s in sentences) {
      final bytes = utf8.encode(s);
      sock.add(bytes);
      sock.add([0]);
    }
    sock.add([0]);
    return completer.future;
  }

  void close() {
    _secureSocket?.destroy();
    _socket?.destroy();
  }
}
