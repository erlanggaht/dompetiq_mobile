import 'package:flutter/material.dart';

import 'package:dompetiq/core/app_theme.dart';
import 'package:dompetiq/l10n/generated/app_localizations.dart';
import 'package:dompetiq/core/cache_manager.dart';
import 'package:dompetiq/core/device_id.dart';
import 'package:dompetiq/core/format.dart';
import 'package:dompetiq/core/network/server_error.dart';
import 'package:dompetiq/feat/account_transfer/account_transfer_service.dart';
import 'package:dompetiq/widgets/amount_field.dart';
import 'package:dompetiq/widgets/app_bottom_nav.dart';
import 'package:dompetiq/widgets/app_page_header.dart';

class BalanceTransferScreen extends StatefulWidget {
  final VoidCallback? onOpenMenu;
  final VoidCallback? onOpenNotifications;
  final bool hasUnreadNotifications;
  final bool showBottomNav;
  final ValueChanged<bool>? onServerError;
  final VoidCallback? onChanged;

  const BalanceTransferScreen({
    super.key,
    this.onOpenMenu,
    this.onOpenNotifications,
    this.hasUnreadNotifications = false,
    this.showBottomNav = false,
    this.onServerError,
    this.onChanged,
  });

  @override
  State<BalanceTransferScreen> createState() => _BalanceTransferScreenState();
}

class _BalanceTransferScreenState extends State<BalanceTransferScreen> {
  final _service = AccountTransferService();
  List<Map<String, dynamic>> _accounts = [];
  bool _loading = true;
  String? _error;
  bool _submitting = false;
  bool _showAmountPad = false;

  int? _fromId;
  int? _toId;
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  String? _requestId;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    await CacheManager.clearAll();
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await _service.loadAccounts();
      if (!mounted) return;
      final accounts = (data['accounts'] as List? ?? [])
          .cast<Map<String, dynamic>>();
      setState(() {
        _accounts = accounts;
        _loading = false;
        _error = null;
      });
      widget.onServerError?.call(false);
    } catch (e) {
      if (!mounted) return;
      final serverError = isServerConnectionError(e);
      widget.onServerError?.call(serverError);
      final message = e.toString().replaceFirst('Exception: ', '');
      setState(() {
        _loading = false;
        _error = message;
      });
    }
  }

  Future<void> _submit() async {
    if (_submitting) return;
    final amount =
        int.tryParse(_amountController.text.replaceAll('.', '')) ?? 0;
    if (_fromId == null || _toId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Choose source and destination accounts')),
      );
      return;
    }
    if (_fromId == _toId) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Different accounts required')),
      );
      return;
    }
    if (amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Amount must be greater than 0')),
      );
      return;
    }
    if (amount > 2147483647) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Amount must be at most 2,147,483,647')),
      );
      return;
    }
    _requestId ??= generateUuidV4();
    setState(() => _submitting = true);
    try {
      final result = await _service.transfer(
        requestId: _requestId!,
        fromAccountId: _fromId!,
        toAccountId: _toId!,
        amount: amount,
        note: _noteController.text.trim().isEmpty
            ? null
            : _noteController.text.trim(),
        transactionDate: DateTime.now(),
      );
      if (!mounted) return;
      _requestId = null;
      widget.onChanged?.call();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Transferred ${formatRupiah(amount)} from ${result['fromName']} to ${result['toName']}',
          ),
        ),
      );
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      final message = e.toString().replaceFirst('Exception: ', '');
      if (message.contains('401') ||
          message.toLowerCase().contains('unauthorized')) {
        Navigator.pushNamedAndRemoveUntil(context, '/auth/login', (_) => false);
        return;
      }
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                AppPageHeader(title: 'Balance Transfer'),
                Expanded(
                  child: _loading
                      ? const Center(child: CircularProgressIndicator())
                      : _error != null
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(_error!, textAlign: TextAlign.center),
                                const SizedBox(height: 16),
                                OutlinedButton(
                                  onPressed: _load,
                                  child: Text(
                                    AppLocalizations.of(context)!.commonRetry,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : ListView(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                          children: [
                            Text(
                              'Source account',
                              style: TextStyle(
                                fontSize: 13,
                                color: colors.grey,
                                letterSpacing: 0.2,
                              ),
                            ),
                            const SizedBox(height: 6),
                            DropdownButtonFormField<int>(
                              initialValue: _fromId,
                              decoration: const InputDecoration(
                                labelText: 'From',
                                border: OutlineInputBorder(),
                              ),
                              items: [
                                for (final a in _accounts)
                                  DropdownMenuItem<int>(
                                    value: (a['id'] as num).toInt(),
                                    child: Text(
                                      '${a['name']} · ${formatRupiah((a['balance'] as num).toInt())}',
                                    ),
                                  ),
                              ],
                              onChanged: (v) => setState(() {
                                _fromId = v;
                                if (_toId == v) _toId = null;
                              }),
                            ),
                            const SizedBox(height: 18),
                            Text(
                              'Destination account',
                              style: TextStyle(
                                fontSize: 13,
                                color: colors.grey,
                                letterSpacing: 0.2,
                              ),
                            ),
                            const SizedBox(height: 6),
                            DropdownButtonFormField<int>(
                              initialValue:
                                  _accounts.any(
                                    (a) =>
                                        (a['id'] as num).toInt() == _toId &&
                                        (a['id'] as num).toInt() != _fromId,
                                  )
                                  ? _toId
                                  : null,
                              decoration: const InputDecoration(
                                labelText: 'To',
                                border: OutlineInputBorder(),
                              ),
                              items: [
                                for (final a in _accounts)
                                  if (a['id'] != _fromId)
                                    DropdownMenuItem<int>(
                                      value: (a['id'] as num).toInt(),
                                      child: Text(
                                        '${a['name']} · ${formatRupiah((a['balance'] as num).toInt())}',
                                      ),
                                    ),
                              ],
                              onChanged: (v) => setState(() => _toId = v),
                            ),
                            const SizedBox(height: 18),
                            AmountField(
                              controller: _amountController,
                              label: 'Amount',
                              useInternalKeypad: false,
                              autofocus: true,
                              onTap: () =>
                                  setState(() => _showAmountPad = true),
                              onChanged: () => setState(() {}),
                            ),
                            const SizedBox(height: 14),
                            TextField(
                              controller: _noteController,
                              maxLength: 500,
                              onTap: () =>
                                  setState(() => _showAmountPad = false),
                              decoration: const InputDecoration(
                                labelText: 'Note (optional)',
                                border: OutlineInputBorder(),
                              ),
                            ),
                            const SizedBox(height: 24),
                            SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: FilledButton(
                                onPressed: _submitting ? null : _submit,
                                style: FilledButton.styleFrom(
                                  backgroundColor: colors.accent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: _submitting
                                    ? const SizedBox(
                                        width: 22,
                                        height: 22,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : Text(
                                        _fromId != null && _toId != null
                                            ? 'Transfer ${formatRupiah(int.tryParse(_amountController.text.replaceAll('.', '')) ?? 0)}'
                                            : 'Transfer',
                                        style: const TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        ),
                ),
              ],
            ),
          ),
          if (_showAmountPad && !_loading && _error == null)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: AmountKeypad(
                fullWidth: true,
                onDigit: (digit) {
                  final keys = AmountKeys(_amountController);
                  keys.append(digit);
                  setState(() {});
                },
                onBackspace: () {
                  final keys = AmountKeys(_amountController);
                  keys.backspace();
                  setState(() {});
                },
                onQuickAmount: (value) {
                  final keys = AmountKeys(_amountController);
                  keys.set(value);
                  setState(() {});
                },
                onDone: () => setState(() => _showAmountPad = false),
              ),
            ),
          if (widget.showBottomNav && !_showAmountPad)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: AppBottomNav(onHome: () => Navigator.pop(context)),
            ),
        ],
      ),
    );
  }
}
