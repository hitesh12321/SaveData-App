import 'package:shared_preferences/shared_preferences.dart';

import 'models.dart';

class PreferencesService {
  Future saveSettings(Settings settings) async {
    // ignore: non_constant_identifier_names
    final Prefs =
        await SharedPreferences.getInstance(); //here shared_preferences class/package is used ...

    if (settings.isEmployed != null) {
      await Prefs.setBool('employment', settings.isEmployed!);
    }

    if (settings.username != null) {
      await Prefs.setString('username', settings.username!);
    }
    if (settings.gender != null) {
      await Prefs.setString('gender', settings.gender!.name); // ✅ Better
    }
    if (settings.currentLanguageset != null) {
      await Prefs.setStringList(
        'language',
        settings.currentLanguageset!
            .map((lang) => lang.index.toString())
            .toList(),
      );
      //here we first change Emum to index then to string and use map to do that and then toList() converts the map to the list...
    }

    print('save setting preferenceServces successfully implemented');
  }

  Future<Settings?> getSettings() async {
    final prefs = await SharedPreferences.getInstance();

    final username = prefs.getString('username');
    final employment = prefs.getBool('employment');
    final gender = prefs.getString('gender');
    final languageStringList = prefs.getStringList('language');
    List<Language>? languages;
    if (languageStringList != null) {
      languages = languageStringList
          .map((index) => Language.values[int.parse(index)])
          .toList();
    }

    return Settings(
      username,
      gender != null ? Gender.values.byName(gender) : null,
      employment,
      currentLanguageset: languages?.toSet(),
    );
  }
}
