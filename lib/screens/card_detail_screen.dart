import 'package:flutter/material.dart';

import 'package:dompetiq/core/app_theme.dart';
import 'package:dompetiq/l10n/generated/app_localizations.dart';
import 'package:dompetiq/feat/card/card_service.dart';
import 'package:dompetiq/widgets/card_visual.dart';

class CardDetailScreen extends StatefulWidget {
  final Map<String, dynamic> card;
  final int index;
  final List<Map<String, dynamic>> cards;

  const CardDetailScreen({
    super.key,
    required this.card,
    required this.index,
    required this.cards,
  });

  @override
  State<CardDetailScreen> createState() => _CardDetailScreenState();
}

class _CardDetailScreenState extends State<CardDetailScreen> {
  final _service = CardService();
  bool _busy = false;

  Future<void> _closeCard() async {
    if (_busy) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.cardDetailCloseCardQuestion),
        content: const Text('This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(AppLocalizations.of(context)!.cardDetailCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(AppLocalizations.of(context)!.cardDetailCloseCard),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _busy = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      var result = await _service.close(widget.card['rekeningUserId'] as int);
      if (result['needTransfer'] == true) {
        if (!mounted) return;
        final targetId = await showModalBottomSheet<int>(
          context: context,
          builder: (context) => SafeArea(
            child: ListView(
              shrinkWrap: true,
              children: [
                ListTile(title: Text(AppLocalizations.of(context)!.cardDetailMoveBalanceTo)),
                for (final other in widget.cards.where(
                  (item) =>
                      item['rekeningUserId'] != widget.card['rekeningUserId'],
                ))
                  ListTile(
                    title: Text(other['name'] as String? ?? 'Account'),
                    onTap: () => Navigator.pop(
                      context,
                      (other['rekeningUserId'] as num).toInt(),
                    ),
                  ),
              ],
            ),
          ),
        );
        if (targetId == null) return;
        result = await _service.close(
          widget.card['rekeningUserId'] as int,
          targetRekeningUserId: targetId,
        );
        if (result['needTransfer'] == true) {
          throw Exception('Could not transfer the card balance');
        }
      }
      if (!mounted) return;
      Navigator.pop(context, true);
      messenger.showSnackBar(
        const SnackBar(content: Text('Card closed successfully')),
      );
    } catch (e) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _setActive(bool active) async {
    if (widget.card['name'] == 'Uang Tunai' && !active) return;
    try {
      await _service.setActive(widget.card['rekeningUserId'] as int, active);
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
        );
      }
    }
  }

  Future<void> _settings() async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.star_outline),
              title: Text(AppLocalizations.of(context)!.cardDetailMakePrimary),
              onTap: () async {
                await _service.setPrimary(widget.card['rekeningUserId'] as int);
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Primary card updated')),
                  );
                  Navigator.pop(context, true);
                }
              },
            ),
            if (widget.card['name'] != 'Uang Tunai')
              ListTile(
                leading: Icon(
                  widget.card['isActive'] == true
                      ? Icons.block
                      : Icons.check_circle_outline,
                ),
                title: Text(
                  widget.card['isActive'] == true
                      ? 'Disable card'
                      : 'Enable card',
                ),
                onTap: () {
                  Navigator.pop(context);
                  _setActive(widget.card['isActive'] != true);
                },
              ),
            if (widget.card['name'] != 'Uang Tunai')
              ListTile(
                enabled: !_busy,
                leading: const Icon(Icons.delete_outline, color: Colors.red),
                title: Text(AppLocalizations.of(context)!.cardDetailCloseCard),
                onTap: () {
                  Navigator.pop(context);
                  _closeCard();
                },
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final name = widget.card['name'] as String? ?? 'Card';
    final last4 = '${widget.card['last4'] ?? ''}';
    final saldo = (widget.card['saldo'] as num?)?.toInt() ?? 0;
    final active = widget.card['isActive'] == true;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.close, color: colors.ink, size: 28),
              ),
            ),
            const SizedBox(height: 12),
            CardVisual(
              name: name,
              last4: last4,
              saldo: saldo,
              isActive: active,
              index: widget.index,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _Action(
                  icon: Icons.visibility_outlined,
                  label: AppLocalizations.of(context)!.cardDetailShowDetails,
                  onTap: () => showModalBottomSheet<void>(
                    context: context,
                    builder: (_) => SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Center(
                              child: Container(
                                width: 38,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: colors.grey,
                                  borderRadius: BorderRadius.circular(9),
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              name,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 18),
                            _DetailRow(AppLocalizations.of(context)!.cardDetailBalance, 'Rp $saldo'),
                            _DetailRow(AppLocalizations.of(context)!.cardDetailCardNumber, '•••• $last4'),
                            _DetailRow(
                              AppLocalizations.of(context)!.cardDetailStatus,
                              active ? AppLocalizations.of(context)!.cardDetailActive : AppLocalizations.of(context)!.cardDetailInactive,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                _Action(
                  icon: active ? Icons.block : Icons.check_circle_outline,
                  label: active ? AppLocalizations.of(context)!.cardDetailDisable : AppLocalizations.of(context)!.cardDetailEnable,
                  onTap: widget.card['name'] == 'Uang Tunai'
                      ? null
                      : () => _setActive(!active),
                ),
                _Action(
                  icon: Icons.settings_outlined,
                  label: AppLocalizations.of(context)!.cardDetailSettings,
                  onTap: _settings,
                ),
              ],
            ),
            const SizedBox(height: 28),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: colors.ink.withValues(alpha: 0.05),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    AppLocalizations.of(context)!.cardDetailRecentActivity,
                    style: TextStyle(
                      color: colors.ink,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 28),
                  Text(
                    AppLocalizations.of(context)!.cardDetailNoRecentActivity,
                    style: TextStyle(color: colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow(this.label, this.value);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(
      children: [
        Expanded(
          child: Text(label, style: TextStyle(color: context.appColors.grey)),
        ),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    ),
  );
}

class _Action extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _Action({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 92,
    child: Column(
      children: [
        IconButton(
          onPressed: onTap,
          style: IconButton.styleFrom(
            backgroundColor: context.appColors.border.withValues(alpha: 0.45),
            foregroundColor: context.appColors.ink,
            fixedSize: const Size(48, 48),
          ),
          icon: Icon(icon),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(color: context.appColors.grey, fontSize: 12),
        ),
      ],
    ),
  );
}
