enum Gender { MALE, FEMALE, OTHER }

enum Language { KOTLIN, JAVA, CPP, HTML, DART }

class Settings {
  String? username;
  Gender? gender;
  bool? isEmployed;
  Set<Language>? currentLanguageset;

  Settings(
    this.username,
    this.gender,
    this.isEmployed,
    {this.currentLanguageset}
  );
}
