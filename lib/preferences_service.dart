import 'package:shared_preferences/shared_preferences.dart';
import 'models.dart';


class PreferencesService {
  // Save settings
  Future<void> saveSettings(Settings settings) async {
    try {
      final preferences = await SharedPreferences.getInstance();

      await preferences.setString('username', settings.username);
      await preferences.setBool('isEmployed', settings.isEmployed);
      await preferences.setInt('gender', settings.gender.index);
      await preferences.setStringList(
        'programmingLanguages',
        settings.programmingLanguages
            .map((lang) => lang.index.toString())
            .toList(),
      );

      print('Settings saved');
    } catch (e) {
      print('Error saving settings: $e');
    }
  }

  // Get settings
  Future<Settings> getSettings() async {
    try {
      final preferences = await SharedPreferences.getInstance();

      final username = preferences.getString('username') ?? '';
      final isEmployed = preferences.getBool('isEmployed') ?? false;
      final gender = Gender.values[preferences.getInt('gender') ?? 0];

      final programmingLanguagesIndices =
          preferences.getStringList('programmingLanguages') ?? [];

      final programmingLanguages = programmingLanguagesIndices
          .map(
            (stringIndex) =>
                ProgrammingLanguage.values[int.parse(stringIndex)],
          )
          .toSet();

      return Settings(
        username: username,
        gender: gender,
        programmingLanguages: programmingLanguages,
        isEmployed: isEmployed,
      );
    } catch (e) {
      print('Error loading settings: $e');

      // Return default settings if error occurs
      return Settings(
        username: '',
        gender: Gender.Female,
        programmingLanguages: {},
        isEmployed: false,
      );
    }
  }
}
