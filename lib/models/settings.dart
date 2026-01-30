import 'package:hive/hive.dart';

part 'settings.g.dart';

@HiveType(typeId: 2)
class Settings extends HiveObject {
  @HiveField(0)
  bool isDarkMode;

  @HiveField(1)
  String languageCode;

  Settings({
    this.isDarkMode = false,
    this.languageCode = 'en',
  });

  Future<void> updateSettings({
    bool? isDarkMode,
    String? languageCode,
  }) async {
    if (isDarkMode != null) this.isDarkMode = isDarkMode;
    if (languageCode != null) this.languageCode = languageCode;
    await save();
  }
}
