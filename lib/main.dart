import 'package:flutter/material.dart';
import 'package:dompetiq/core/balance_visibility.dart';
import 'package:dompetiq/core/app_theme.dart';
import 'package:dompetiq/core/network/dio_client.dart';
import 'package:dompetiq/core/theme_mode_store.dart';
import 'package:dompetiq/feat/auth/login_service.dart';
import 'package:dompetiq/screens/forgot_password_screen.dart';
import 'package:dompetiq/screens/login_screen.dart';
import 'package:dompetiq/screens/main_screen.dart';
import 'package:dompetiq/screens/register_screen.dart';
import 'package:dompetiq/widgets/biometric_gate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DioClient.loadSession();
  await BalanceVisibility.load();
  final themeModeStore = ThemeModeStore();
  await themeModeStore.load();
  ThemeModeStore.active = themeModeStore;

  final authService = AuthService();
  final isLoggedIn = await authService.isSessionValid().catchError((_) => true);
  final initialRoute = isLoggedIn ? '/' : '/auth/login';

  runApp(MyApp(initialRoute: initialRoute, themeModeStore: themeModeStore));
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  final ThemeModeStore themeModeStore;

  const MyApp({
    super.key,
    required this.initialRoute,
    required this.themeModeStore,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeModeStore,
      builder: (context, _) => MaterialApp(
        title: 'Dompetiq',
        theme: appLightTheme,
        darkTheme: appDarkTheme,
        themeMode: themeModeStore.mode,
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
