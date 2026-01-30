import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../models/settings.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsBox = Hive.box<Settings>('settings');

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        title: Text('settings'.tr),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ValueListenableBuilder(
          valueListenable: settingsBox.listenable(),
          builder: (context, Box<Settings> box, _) {
            final currentSettings =
                box.get('settings', defaultValue: Settings())!;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Theme
                Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          'theme'.tr,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: Text('dark_mode'.tr),
                        value: currentSettings.isDarkMode,
                        onChanged: (value) async {
                          await currentSettings.updateSettings(isDarkMode: value);
                          Get.changeThemeMode(
                              value ? ThemeMode.dark : ThemeMode.light);
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Language using RadioGroup
                Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          'language'.tr,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ),
                      const Divider(height: 1),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            RadioListTile<String>(
                              title: Text('english'.tr),
                              value: 'en',
                              groupValue: currentSettings.languageCode,
                              onChanged: (value) async {
                                if (value != null) {
                                  await currentSettings.updateSettings(languageCode: value);
                                  Get.updateLocale(Locale(value));
                                }
                              },
                            ),
                            RadioListTile<String>(
                              title: Text('arabic'.tr),
                              value: 'ar',
                              groupValue: currentSettings.languageCode,
                              onChanged: (value) async {
                                if (value != null) {
                                  await currentSettings.updateSettings(languageCode: value);
                                  Get.updateLocale(Locale(value));
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
