import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import 'package:dompetiq/core/balance_visibility.dart';
import 'package:dompetiq/core/app_theme.dart';
import 'package:dompetiq/core/format.dart';
import 'package:dompetiq/l10n/generated/app_localizations.dart';
import 'package:dompetiq/widgets/app_top_bar.dart';

class HomeHeader extends StatelessWidget {
  final int balance;
  final int income;
  final int spending;
  final int savedInSavings;
  final VoidCallback? onOpenMenu;
  final VoidCallback? onOpenNotifications;
  final bool hasUnreadNotifications;

  const HomeHeader({
    super.key,
    required this.balance,
    required this.income,
    required this.spending,
    this.savedInSavings = 0,
    this.onOpenMenu,
    this.onOpenNotifications,
    this.hasUnreadNotifications = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colors.accent, colors.accent.withValues(alpha: 0.72)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Column(
            children: [
              AppTopBar(
                title: 'DompetIQ',
                onOpenMenu: onOpenMenu,
                onOpenNotifications: onOpenNotifications,
                foreground: Colors.white,
                hasUnreadNotifications: hasUnreadNotifications,
              ),
              const SizedBox(height: 36),
              Text(
                'IDR',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.72),
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 12),
              ValueListenableBuilder<bool>(
                valueListenable: BalanceVisibility.visible,
                builder: (context, visible, _) => Column(
                  children: [
                    _BalanceRow(amount: balance, visible: visible),
                    const SizedBox(height: 10),
                    Text(
                      AppLocalizations.of(context)!.homeAvailableBalance,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.72),
                        fontSize: 13,
                        letterSpacing: 0.2,
                      ),
                    ),
                    if (savedInSavings > 0) ...[
                      const SizedBox(height: 6),
                      Text(
                        '${AppLocalizations.of(context)!.homeSavedInSavings}: ${formatRupiah(savedInSavings)} (${formatRupiah(balance + savedInSavings)} total)',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.72),
                          fontSize: 12,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _SummaryItem(
                          label: AppLocalizations.of(context)!.homeIncome,
                          amount: visible ? formatRupiah(income) : '••••••',
                        ),
                        Container(
                          width: 1,
                          height: 28,
                          margin: const EdgeInsets.symmetric(horizontal: 24),
                          color: Colors.white.withValues(alpha: 0.24),
                        ),
                        _SummaryItem(
                          label: AppLocalizations.of(context)!.homeSpending,
                          amount: visible ? formatRupiah(spending) : '••••••',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 108),
            ],
          ),
        ),
      ),
    );
  }
}

class _BalanceRow extends StatelessWidget {
  final int amount;
  final bool visible;

  const _BalanceRow({required this.amount, required this.visible});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: AppLocalizations.of(context)!.homeToggleBalance,
      child: GestureDetector(
        onTap: () => BalanceVisibility.toggle(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  visible ? formatRupiah(amount) : '••••••',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.1,
                    height: 1.25,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 6),
            ExcludeSemantics(
              child: IconButton(
                onPressed: () => BalanceVisibility.toggle(),
                icon: Icon(
                  visible
                      ? PhosphorIconsRegular.lockOpen
                      : PhosphorIconsRegular.lock,
                ),
                iconSize: 20,
                color: Colors.white.withValues(alpha: 0.72),
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                tooltip: visible ? AppLocalizations.of(context)!.homeHideBalance : AppLocalizations.of(context)!.homeShowBalance,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final String amount;

  const _SummaryItem({required this.label, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.72),
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          amount,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
