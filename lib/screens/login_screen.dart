import 'package:flutter/material.dart';

import 'package:dompetiq/core/device_id.dart';
import 'package:dompetiq/feat/auth/login_service.dart';
import 'package:dompetiq/core/app_theme.dart';
import 'package:dompetiq/l10n/generated/app_localizations.dart';
import 'package:dompetiq/screens/device_limit_screen.dart';
import 'package:dompetiq/screens/pin_verification_screen.dart';
import 'package:dompetiq/widgets/app_submit_button.dart';
import 'package:dompetiq/widgets/app_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _authService = AuthService();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _handleLogin() async {
    final l10n = AppLocalizations.of(context)!;
    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    if (username.isEmpty || password.isEmpty) {
      _showSnack(l10n.authAllFieldsRequired);
      return;
    }

    setState(() => _isLoading = true);

    try {
      final response = await _authService.login(
        username: username,
        password: password,
        deviceId: await DeviceId.get(),
      );

      final data = response['data'];
      if (data == null) {
        throw Exception(l10n.commonError);
      }

      if (!mounted) return;

      if (data['requiresPin'] != true) {
        Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
        return;
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PinVerificationScreen(
            challengeToken: data['challengeToken'],
            expiresAt: DateTime.parse(data['expiresAt']),
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      if (e is MaxDeviceException) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const DeviceLimitScreen()),
        );
        return;
      }
      _showSnack(e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                l10n.authWelcome,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 26,
                  color: colors.ink,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.authSignInToContinue,
                style: TextStyle(fontSize: 18, color: colors.ink),
              ),
              const SizedBox(height: 26),
              AppTextField(
                controller: _usernameController,
                label: l10n.authUsername,
                prefixIcon: Icons.person_outline,
              ),
              const SizedBox(height: 16),
              AppTextField(
                controller: _passwordController,
                label: l10n.authPassword,
                prefixIcon: Icons.lock_outline,
                obscureText: true,
              ),
              const SizedBox(height: 26),
              AppSubmitButton(
                label: l10n.authLogin,
                loading: _isLoading,
                onPressed: _handleLogin,
              ),
              const SizedBox(height: 26),
              GestureDetector(
                onTap: () =>
                    Navigator.pushNamed(context, '/auth/forgot-password'),
                child: Text(
                  l10n.authForgotPassword,
                  style: TextStyle(
                    fontSize: 14,
                    color: colors.accent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/auth/register'),
                child: Text(
                  l10n.authDontHaveAccount,
                  style: TextStyle(
                    fontSize: 14,
                    color: colors.accent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
