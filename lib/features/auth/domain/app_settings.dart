class AppSettings {
  const AppSettings({this.controlReminders = false, this.languageTag = 'en_US'});

  final bool controlReminders;
  final String languageTag;

  AppSettings copyWith({bool? controlReminders, String? languageTag}) {
    return AppSettings(controlReminders: controlReminders ?? this.controlReminders, languageTag: languageTag ?? this.languageTag);
  }
}
