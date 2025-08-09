import 'package:flutter/material.dart';
import 'package:jinkoo_demo/theme/jinkoo_theme.dart';
import 'package:jinkoo_demo/screens/jinkoo_home_screen.dart';
import 'dart:io';

void main() {
  runApp(const JinkooApp());
  // 主动访问本地网络，触发 iOS 本地网络权限弹窗
  try {
    HttpClient().getUrl(Uri.parse('http://192.168.1.250:9101'));
  } catch (_) {}
  RawDatagramSocket.bind(InternetAddress.anyIPv4, 0).then((socket) {
    socket.send([1, 2, 3], InternetAddress('192.168.1.250'), 9101);
    socket.close();
  });
}

class JinkooApp extends StatelessWidget {
  const JinkooApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jinkoo',
      debugShowCheckedModeBanner: false,
      theme: JinkooTheme.lightTheme,
      home: JinkooHomeScreen(),
    );
  }
} 