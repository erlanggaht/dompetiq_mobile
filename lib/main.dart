import 'package:flutter/material.dart';
import 'package:dompetiq/core/balance_visibility.dart';
import 'package:dompetiq/core/app_theme.dart';
import 'package:dompetiq/core/locale_store.dart';
import 'package:dompetiq/core/network/dio_client.dart';
import 'package:dompetiq/core/theme_mode_store.dart';
import 'package:dompetiq/feat/auth/login_service.dart';
import 'package:dompetiq/screens/forgot_password_screen.dart';
import 'package:dompetiq/screens/login_screen.dart';
import 'package:dompetiq/screens/main_screen.dart';
import 'package:dompetiq/screens/register_screen.dart';
import 'package:dompetiq/l10n/generated/app_localizations.dart';
import 'package:dompetiq/widgets/biometric_gate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DioClient.loadSession();
  await BalanceVisibility.load();
  final themeModeStore = ThemeModeStore();
  await themeModeStore.load();
  ThemeModeStore.active = themeModeStore;
  final localeStore = LocaleStore();
  await localeStore.load();
  LocaleStore.active = localeStore;

  final authService = AuthService();
  final isLoggedIn = await authService.isSessionValid().catchError((_) => true);
  final initialRoute = isLoggedIn ? '/' : '/auth/login';

  runApp(MyApp(initialRoute: initialRoute, themeModeStore: themeModeStore, localeStore: localeStore));
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  final ThemeModeStore themeModeStore;
  final LocaleStore localeStore;

  const MyApp({
    super.key,
    required this.initialRoute,
    required this.themeModeStore,
    required this.localeStore,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([themeModeStore, localeStore]),
      builder: (context, _) => MaterialApp(
        title: 'Dompetiq',
        theme: appLightTheme,
        darkTheme: appDarkTheme,
        themeMode: themeModeStore.mode,
        locale: localeStore.locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        navigatorKey: DioClient.navigatorKey,
        routes: {
          '/': (context) => const BiometricGate(child: MainScreen()),
          '/auth/login': (context) => LoginScreen(),
          '/auth/register': (context) => const RegisterScreen(),
          '/auth/forgot-password': (context) => const ForgotPasswordScreen(),
        },
        initialRoute: initialRoute,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
