import 'package:flutter/material.dart';

import 'package:dompetiq/core/app_theme.dart';
import 'package:dompetiq/l10n/generated/app_localizations.dart';

import 'package:dompetiq/feat/settings/security_service.dart';
import 'package:dompetiq/widgets/app_page_header.dart';
import 'package:dompetiq/widgets/pin_input.dart';
import 'package:dompetiq/widgets/app_password_field.dart';
import 'package:dompetiq/widgets/app_submit_button.dart';

class ChangePinScreen extends StatefulWidget {
  const ChangePinScreen({super.key});

  @override
  State<ChangePinScreen> createState() => _ChangePinScreenState();
}

class _ChangePinScreenState extends State<ChangePinScreen> {
  final _securityService = SecurityService();
  final _passwordController = TextEditingController();
  final _newPinController = TextEditingController();
  final _confirmPinController = TextEditingController();
  bool _loadingStatus = true;
  bool _hasPin = false;
  bool _isSaving = false;
  String? _loadError;

  @override
  void initState() {
    super.initState();
    _loadStatus();
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _newPinController.dispose();
    _confirmPinController.dispose();
    super.dispose();
  }

  Future<void> _loadStatus() async {
    setState(() {
      _loadingStatus = true;
      _loadError = null;
    });
    try {
      final hasPin = await _securityService.getPinStatus();
      if (!mounted) return;
      setState(() {
        _hasPin = hasPin;
        _loadingStatus = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loadError = e.toString().replaceFirst('Exception: ', '');
        _loadingStatus = false;
      });
    }
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _handleSave() async {
    final password = _passwordController.text;
    final newPin = _newPinController.text;
    final confirmPin = _confirmPinController.text;

    if (_hasPin && password.isEmpty) {
      _showSnack('Account password is required');
      return;
    }
    if (newPin.length != 4) {
      _showSnack('New PIN must be 4 digits');
      return;
    }
    if (newPin != confirmPin) {
      _showSnack('PINs do not match');
      return;
    }

    setState(() => _isSaving = true);

    try {
      await _securityService.savePin(
        pin: newPin,
        confirmPin: confirmPin,
        password: _hasPin ? password : null,
      );
      if (!mounted) return;
      _showSnack(_hasPin ? 'PIN updated' : 'PIN activated');
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      _showSnack(e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppPageHeader(title: AppLocalizations.of(context)!.settingsChangePin),
            Expanded(child: _buildContent()),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (_loadingStatus) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_loadError != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_loadError!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 16),
            OutlinedButton(onPressed: _loadStatus, child: Text(AppLocalizations.of(context)!.commonRetry)),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 18),
          _FieldLabel('New PIN'),
          const SizedBox(height: 12),
          PinInputField(controller: _newPinController),
          const SizedBox(height: 24),
          _FieldLabel('Confirm New PIN'),
          const SizedBox(height: 12),
          PinInputField(controller: _confirmPinController),
          if (_hasPin) ...[
            const SizedBox(height: 32),
            AppPasswordField(
              controller: _passwordController,
              label: AppLocalizations.of(context)!.authPassword,
            ),
          ],
          const SizedBox(height: 34),
          AppSubmitButton(
            label: _hasPin ? 'Save New PIN' : 'Activate PIN',
            loading: _isSaving,
            onPressed: _handleSave,
          ),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;

  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: TextStyle(
      color: context.appColors.grey,
      fontSize: 14,
      fontWeight: FontWeight.w600,
    ),
  );
}
