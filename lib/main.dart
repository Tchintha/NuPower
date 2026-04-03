import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'backend/in_memory_auth_storage.dart';
import 'backend/progress_repository.dart';
import 'backend/supabase_keys.dart';
import 'backend/app_localization.dart';
import 'backend/language_service.dart';

import 'ui/portal_design.dart';
import 'pages/education_page.dart';
import 'pages/contact_page.dart';
import 'pages/dashboards_page.dart';
import 'pages/home_page.dart';
import 'pages/kids_adventure_page.dart';
import 'pages/kids_page.dart';
import 'pages/legal_page.dart';
import 'pages/market_page.dart';
import 'pages/mining_page.dart';
import 'pages/privacy_page.dart';
import 'pages/safety_page.dart';
import 'pages/technology_page.dart';
import 'pages/terms_page.dart';
import 'pages/updates_page.dart';
import 'pages/chatbot_page.dart';
import 'pages/fpu_deployment_page.dart';
import 'widgets/account_sheet.dart';
import 'widgets/auth_sheet.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const UraniumMobileApp());
}

class UraniumMobileApp extends StatefulWidget {
  const UraniumMobileApp({super.key});

  @override
  State<UraniumMobileApp> createState() => _UraniumMobileAppState();
}

class _UraniumMobileAppState extends State<UraniumMobileApp> {
  late final Future<Supabase> _supabaseBootstrapFuture;
  late LanguageService _languageService;
  Locale _locale = const Locale('en');

  @override
  void initState() {
    super.initState();
    _languageService = LanguageService();
    _supabaseBootstrapFuture = Supabase.initialize(
      url: SupabaseKeys.url,
      anonKey: SupabaseKeys.anonKey,
      authOptions: const FlutterAuthClientOptions(
        localStorage: InMemoryLocalStorage(),
        pkceAsyncStorage: InMemoryGotrueAsyncStorage(),
      ),
    );
  }

  void _setLocale(Locale locale) {
    setState(() {
      _locale = locale;
      _languageService.setLanguage(locale.languageCode);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Uranium Portal',
      locale: _locale,
      localizationsDelegates: const [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('ru'),
      ],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0A6C63),
          primary: const Color(0xFF0A6C63),
          secondary: const Color(0xFFE6AF2E),
          surface: const Color(0xFFF8F9F7),
        ),
        useMaterial3: true,
      ),
      home: FutureBuilder<Supabase>(
        future: _supabaseBootstrapFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const _StartupScreen(
              title: 'Loading Uranium Portal',
              message: 'Preparing secure sync and authentication...',
            );
          }

          if (snapshot.hasError) {
            return _StartupErrorScreen(
              error: snapshot.error,
            );
          }

          return AppShell(onLocaleChange: _setLocale);
        },
      ),
    );
  }
}

class _StartupScreen extends StatelessWidget {
  const _StartupScreen({required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 42,
                height: 42,
                child: CircularProgressIndicator(strokeWidth: 3),
              ),
              const SizedBox(height: 20),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StartupErrorScreen extends StatelessWidget {
  const _StartupErrorScreen({required this.error});

  final Object? error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.warning_rounded, size: 44),
              const SizedBox(height: 16),
              Text(
                'Startup error',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'The app could not finish initializing. Check the log for details and restart the app after fixing the issue.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              if (error != null) ...[
                const SizedBox(height: 12),
                Text(
                  error.toString(),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  final Function(Locale) onLocaleChange;

  const AppShell({super.key, required this.onLocaleChange});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _progressRepository = UserProgressRepository();

  StreamSubscription<AuthState>? _authStateSub;
  Session? _session;

  late final List<_AppPage> _allPages;
  late final List<_AppPage> _primaryPages;

  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    
    // Initialize pages once to ensure object identity for indexOf/equality checks
    _allPages = [
      _AppPage(
        title: 'Home',
        icon: Icons.home_rounded,
        body: HomePage(onNavigateByTitle: _goToPageByTitle),
        isPrimary: true,
      ),
      const _AppPage(
        title: 'Mining',
        icon: Icons.landscape_rounded,
        body: MiningPage(),
      ),
      const _AppPage(
        title: 'Market',
        icon: Icons.show_chart_rounded,
        body: MarketPage(),
        isPrimary: true,
      ),
      const _AppPage(
        title: 'Safety',
        icon: Icons.health_and_safety_rounded,
        body: SafetyPage(),
        isPrimary: true,
      ),
      _AppPage(
        title: 'Education',
        icon: Icons.menu_book_rounded,
        body: EducationPage(onNavigateByTitle: _goToPageByTitle),
      ),
      const _AppPage(
          title: 'Technology',
          icon: Icons.memory_rounded,
          body: TechnologyPage()),
      const _AppPage(
          title: 'FPU Simulator',
          icon: Icons.power_settings_new_rounded,
          body: FPUDeploymentPage()),
      const _AppPage(
          title: 'NuChat',
          icon: Icons.chat_rounded,
          body: ChatbotPage(),
          isPrimary: true),
      const _AppPage(
          title: 'Legal', icon: Icons.gavel_rounded, body: LegalPage()),
      const _AppPage(
          title: 'Kids', icon: Icons.child_care_rounded, body: KidsPage()),
      const _AppPage(
          title: 'Kids Adventure',
          icon: Icons.explore_rounded,
          body: KidsAdventurePage()),
      const _AppPage(
          title: 'Dashboards',
          icon: Icons.dashboard_rounded,
          body: DashboardsPage()),
      const _AppPage(
          title: 'Updates', icon: Icons.update_rounded, body: UpdatesPage()),
      const _AppPage(
          title: 'Privacy',
          icon: Icons.privacy_tip_rounded,
          body: PrivacyPage()),
      const _AppPage(
          title: 'Terms', icon: Icons.description_rounded, body: TermsPage()),
      const _AppPage(
          title: 'Contact',
          icon: Icons.contact_mail_rounded,
          body: ContactPage()),
    ];

    _primaryPages = _allPages.where((page) => page.isPrimary).toList(growable: false);

    final auth = Supabase.instance.client.auth;
    _session = auth.currentSession;

    _authStateSub = auth.onAuthStateChange.listen((state) {
      if (!mounted) {
        return;
      }

      setState(() {
        _session = state.session;
      });

      if (state.event == AuthChangeEvent.signedIn) {
        unawaited(_restoreLastVisitedPage());
      }
    });
  }

  @override
  void dispose() {
    _authStateSub?.cancel();
    super.dispose();
  }



  void _goToPage(int index) {
    if (index < 0 || index >= _allPages.length) return;
    
    setState(() {
      _selectedIndex = index;
    });

    unawaited(_persistProgressForIndex(index));
  }

  void _goToPageByTitle(String pageTitle) {
    final index = _allPages.indexWhere((page) => page.title == pageTitle);
    if (index >= 0) {
      _goToPage(index);
    }
  }

  Future<void> _persistProgressForIndex(int index) async {
    final page = _allPages[index];
    final progressPercent = ((index + 1) / _allPages.length) * 100;

    try {
      await _progressRepository.upsertPageProgress(
        pageTitle: page.title,
        progressPercent: progressPercent,
      );
    } catch (_) {
      // Keep navigation responsive even if persistence fails.
    }
  }

  Future<void> _restoreLastVisitedPage() async {
    try {
      final pageTitle = await _progressRepository.getMostRecentPageTitle();
      if (pageTitle == null || !mounted) {
        return;
      }

      final index = _allPages.indexWhere((page) => page.title == pageTitle);
      if (index >= 0 && index != _selectedIndex) {
        setState(() {
          _selectedIndex = index;
        });
      }
    } catch (_) {
      // Non-fatal, ignore restore failures.
    }
  }

  Future<void> _openUserSheet() async {
    final user = _session?.user;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        if (user == null) {
          return const AuthSheet();
        }
        return AccountSheet(user: user);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final currentPage = _allPages[_selectedIndex];

    return Scaffold(
      key: _scaffoldKey,
      extendBody: true,
      appBar: currentPage.title == 'NuChat' ? null : AppBar(
        title: Row(
          children: [
            const Text(
              'NuPower',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 22,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(width: 8),
            if (currentPage.title != 'Home')
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  currentPage.title,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                      ),
                ),
              ),
          ],
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: PortalGradients.shellBar,
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            onSelected: (String value) {
              if (value == 'en' || value == 'ru') {
                widget.onLocaleChange(Locale(value));
              }
            },
            itemBuilder: (BuildContext context) => [
              PopupMenuItem(
                value: 'en',
                child: Text(context.translate('english')),
              ),
              PopupMenuItem(
                value: 'ru',
                child: Text(context.translate('russian')),
              ),
            ],
            child: IconButton(
              tooltip: context.translate('language'),
              onPressed: null,
              icon: const Icon(Icons.language_rounded),
            ),
          ),
          IconButton(
            tooltip: _session == null ? 'Sign up or log in' : context.translate('account'),
            onPressed: _openUserSheet,
            icon: Icon(
              _session == null
                  ? Icons.person_outline_rounded
                  : Icons.account_circle_rounded,
            ),
          ),
        ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  gradient: PortalGradients.brand,
                ),
                child: Text(
                  context.translate('navigation'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: _allPages.length,
                  itemBuilder: (context, index) {
                    final page = _allPages[index];
                    final selected = index == _selectedIndex;
                    return ListTile(
                      leading: Icon(page.icon),
                      title: Text(page.title),
                      selected: selected,
                      onTap: () {
                        Navigator.of(context).pop();
                        _goToPage(index);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      body: currentPage.body,
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Color(0x22000000),
              blurRadius: 20,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: NavigationBar(
          height: 68,
          backgroundColor: Colors.transparent,
          selectedIndex: (() {
            final idx = _primaryPages.indexOf(_allPages[_selectedIndex]);
            return idx < 0 ? 0 : idx;
          })(),
          onDestinationSelected: (index) {
            final selectedPrimary = _primaryPages[index];
            final absoluteIndex = _allPages.indexOf(selectedPrimary);
            _goToPage(absoluteIndex);
          },
          destinations: _primaryPages
              .map(
                (page) => NavigationDestination(
                  icon: Icon(page.icon),
                  label: page.title,
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}

class _AppPage {
  const _AppPage({
    required this.title,
    required this.icon,
    required this.body,
    this.isPrimary = false,
  });

  final String title;
  final IconData icon;
  final Widget body;
  final bool isPrimary;
}
