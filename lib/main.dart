import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'models/task_model.dart';
import 'models/category_model.dart';
import 'models/settings.dart';
import 'screens/task_list_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/translations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  Hive.registerAdapter(TaskAdapter());
  Hive.registerAdapter(CategoryAdapter());
  Hive.registerAdapter(SettingsAdapter());

  await Hive.openBox<Task>('tasks');
  await Hive.openBox<Category>('categories');
  await Hive.openBox<Settings>('settings');

  final settingsBox = Hive.box<Settings>('settings');
  final settings = settingsBox.get('settings', defaultValue: Settings())!;

  runApp(MyApp(
    initialTheme: settings.isDarkMode ? ThemeMode.dark : ThemeMode.light,
    initialLocale: Locale(settings.languageCode),
  ));
}

class MyApp extends StatelessWidget {
  final ThemeMode initialTheme;
  final Locale initialLocale;

  const MyApp({super.key, required this.initialTheme, required this.initialLocale});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      translations: AppTranslations(),
      locale: initialLocale,
      fallbackLocale: const Locale('en'),
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: initialTheme,
      home: const TaskListScreen(),
      getPages: [
        GetPage(name: '/settings', page: () => const SettingsScreen()),
      ],
    );
  }
}
