// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jinkoo_demo/main.dart';

void main() {
  testWidgets('Jinkoo app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const JinkooApp());

    // Verify that the app title is displayed.
    expect(find.text('Jinkoo'), findsOneWidget);
    
    // Verify that some basic UI elements are present.
    expect(find.text('今日活动'), findsOneWidget);
    expect(find.text('最近对话'), findsOneWidget);
    expect(find.text('消息统计'), findsOneWidget);
  });
} 