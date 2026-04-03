import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const _localizedValues = <String, Map<String, String>>{
    'en': {
      'uranium_portal': 'Uranium Portal',
      'home': 'Home',
      'education': 'Education',
      'kids': 'Kids',
      'market': 'Market',
      'mining': 'Mining',
      'technology': 'Technology',
      'safety': 'Safety',
      'updates': 'Updates',
      'chatbot': 'Chatbot',
      'chat_available': 'Ask AI',
      'ask_question': 'Ask a question...',
      'send': 'Send',
      'search_internet': 'Search Internet',
      'loading': 'Loading...',
      'error': 'Error',
      'no_results': 'No results found',
      'offline': 'Offline Mode',
      'language': 'Language',
      'english': 'English',
      'russian': 'Русский',
      'welcome_chat': 'Welcome to the Uranium Portal Assistant! Ask me about uranium mining, education, market data, or technology.',
      'about': 'About',
      'contact': 'Contact',
      'legal': 'Legal',
      'privacy': 'Privacy',
      'terms': 'Terms',
      'dashboards': 'Dashboards',
      'navigation': 'Navigation',
      'settings': 'Settings',
      'account': 'Account',
      'search': 'Search',
      'more': 'More',
      'uranium': 'Uranium',
      'price': 'Price',
      'production': 'Production',
      'reserves': 'Reserves',
      'mining_methods': 'Mining Methods',
      'safety_protocols': 'Safety Protocols',
      'ai_technology': 'AI Technology',
      'sustainable': 'Sustainable',
      'educational': 'Educational',
      'interactive': 'Interactive',
      'features': 'Features',
      'view_all': 'View All',
      'back': 'Back',
      'close': 'Close',
      'save': 'Save',
      'cancel': 'Cancel',
      'confirm': 'Confirm',
      'delete': 'Delete',
      'edit': 'Edit',
    },
    'ru': {
      'uranium_portal': 'Урановый Портал',
      'home': 'Главная',
      'education': 'Образование',
      'kids': 'Дети',
      'market': 'Рынок',
      'mining': 'Добыча',
      'technology': 'Технологии',
      'safety': 'Безопасность',
      'updates': 'Обновления',
      'chatbot': 'Чат-бот',
      'chat_available': 'Спросить ИИ',
      'ask_question': 'Задайте вопрос...',
      'send': 'Отправить',
      'search_internet': 'Поиск в интернете',
      'loading': 'Загрузка...',
      'error': 'Ошибка',
      'no_results': 'Результаты не найдены',
      'offline': 'Офлайн режим',
      'language': 'Язык',
      'english': 'English',
      'russian': 'Русский',
      'welcome_chat': 'Добро пожаловать в помощник Уранового Портала! Спрашивайте меня о добыче урана, образовании, рыночных данных или технологиях.',
      'about': 'О нас',
      'contact': 'Контакты',
      'legal': 'Юридическая информация',
      'privacy': 'Конфиденциальность',
      'terms': 'Условия',
      'dashboards': 'Панели',
      'navigation': 'Навигация',
      'settings': 'Настройки',
      'account': 'Аккаунт',
      'search': 'Поиск',
      'more': 'Ещё',
      'uranium': 'Уран',
      'price': 'Цена',
      'production': 'Производство',
      'reserves': 'Запасы',
      'mining_methods': 'Методы добычи',
      'safety_protocols': 'Протоколы безопасности',
      'ai_technology': 'ИИ Технологии',
      'sustainable': 'Устойчивое развитие',
      'educational': 'Обучение',
      'interactive': 'Интерактив',
      'features': 'Функции',
      'view_all': 'Смотреть всё',
      'back': 'Назад',
      'close': 'Закрыть',
      'save': 'Сохранить',
      'cancel': 'Отмена',
      'confirm': 'Подтвердить',
      'delete': 'Удалить',
      'edit': 'Изменить',
    }
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ru'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) {
    return Future.value(AppLocalizations(locale));
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}

// Extension for easy access
extension AppLocalizationsExtension on BuildContext {
  String translate(String key) => AppLocalizations.of(this).translate(key);
}
