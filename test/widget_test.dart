import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_hive/main.dart';

void main() {
  testWidgets('App starts with initial theme and locale', (WidgetTester tester) async {
    // مرر المعاملات المطلوبة
    await tester.pumpWidget(const MyApp(
      initialTheme: ThemeMode.light,
      initialLocale: Locale('en'),
    ));

    // تحقق من النصوص الأساسية
    expect(find.text('Tasks'), findsOneWidget); // حسب الترجمات الإنجليزية
  });
}
