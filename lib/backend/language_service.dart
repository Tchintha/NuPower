class LanguageService {
  static final LanguageService _instance = LanguageService._internal();
  
  String _currentLanguage = 'en';
  
  factory LanguageService() {
    return _instance;
  }
  
  LanguageService._internal();
  
  String get currentLanguage => _currentLanguage;
  
  void setLanguage(String languageCode) {
    if (['en', 'ru'].contains(languageCode)) {
      _currentLanguage = languageCode;
    }
  }
  
  List<String> get supportedLanguages => ['en', 'ru'];
  
  String getLanguageName(String code) {
    return code == 'ru' ? 'Русский' : 'English';
  }
  
  String getLanguageNativeName(String code) {
    return code == 'ru' ? 'Русский' : 'English';
  }
}
