import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import 'package:dompetiq/screens/balance_transfer_screen.dart';
import 'package:dompetiq/screens/budget_screen.dart';
import 'package:dompetiq/screens/cards_screen.dart';
import 'package:dompetiq/screens/profile_screen.dart';
import 'package:dompetiq/screens/report_screen.dart';
import 'package:dompetiq/screens/savings_screen.dart';
import 'package:dompetiq/screens/settings_screen.dart';
import 'package:dompetiq/screens/transactions_screen.dart';
import 'package:dompetiq/widgets/app_section_header.dart';
import 'package:dompetiq/core/app_theme.dart';
import 'package:dompetiq/l10n/generated/app_localizations.dart';
import 'package:dompetiq/widgets/solid_icon_badge.dart';

class ToolsScreen extends StatelessWidget {
  final VoidCallback? onOpenMenu;
  final VoidCallback? onOpenNotifications;
  final bool hasUnreadNotifications;
  final VoidCallback? onOpenTransactions;
  final VoidCallback? onOpenBudget;
  final VoidCallback? onOpenSavings;
  final VoidCallback? onOpenReport;
  final VoidCallback? onOpenCards;
  final VoidCallback? onOpenBalanceTransfer;
  final VoidCallback? onChanged;

  const ToolsScreen({
    super.key,
    this.onOpenMenu,
    this.onOpenNotifications,
    this.hasUnreadNotifications = false,
    this.onOpenTransactions,
    this.onOpenBudget,
    this.onOpenSavings,
    this.onOpenReport,
    this.onOpenCards,
    this.onOpenBalanceTransfer,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      _Tool(
        AppLocalizations.of(context)!.toolsTransactions,
        PhosphorIconsRegular.receipt,
        onOpenTransactions == null
            ? TransactionsScreen(
                onOpenMenu: onOpenMenu,
                onOpenNotifications: onOpenNotifications,
                hasUnreadNotifications: hasUnreadNotifications,
                showBottomNav: true,
              )
            : null,
        onTap: onOpenTransactions,
      ),
      _Tool(
        AppLocalizations.of(context)!.toolsCards,
        PhosphorIconsRegular.creditCard,
        onOpenCards == null ? const CardsScreen(showBottomNav: true) : null,
        onTap: onOpenCards,
      ),
      _Tool(
        AppLocalizations.of(context)!.toolsBudget,
        PhosphorIconsRegular.chartPieSlice,
        onOpenBudget == null
            ? BudgetScreen(
                onOpenMenu: onOpenMenu,
                onOpenNotifications: onOpenNotifications,
                hasUnreadNotifications: hasUnreadNotifications,
                showBottomNav: true,
              )
            : null,
        onTap: onOpenBudget,
      ),
      _Tool(
        AppLocalizations.of(context)!.toolsSavings,
        PhosphorIconsRegular.piggyBank,
        onOpenSavings == null
            ? SavingsScreen(
                onOpenMenu: onOpenMenu,
                onOpenNotifications: onOpenNotifications,
                hasUnreadNotifications: hasUnreadNotifications,
                showBottomNav: true,
              )
            : null,
        onTap: onOpenSavings,
      ),
      _Tool(
        AppLocalizations.of(context)!.toolsBalanceTransfer,
        PhosphorIconsRegular.arrowsLeftRight,
        onOpenBalanceTransfer == null
            ? BalanceTransferScreen(
                onOpenMenu: onOpenMenu,
                onOpenNotifications: onOpenNotifications,
                hasUnreadNotifications: hasUnreadNotifications,
                showBottomNav: true,
                onChanged: onChanged,
              )
            : null,
        onTap: onOpenBalanceTransfer,
      ),
      _Tool(
        AppLocalizations.of(context)!.toolsReport,
        PhosphorIconsRegular.chartLineUp,
        onOpenReport == null
            ? ReportScreen(
                onOpenMenu: onOpenMenu,
                onOpenNotifications: onOpenNotifications,
                hasUnreadNotifications: hasUnreadNotifications,
                showBottomNav: true,
              )
            : null,
        onTap: onOpenReport,
      ),
      _Tool(
        AppLocalizations.of(context)!.toolsProfile,
        PhosphorIconsRegular.user,
        null,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProfileScreen(onDataReset: onChanged),
          ),
        ),
      ),
      _Tool(
        AppLocalizations.of(context)!.toolsSettings,
        PhosphorIconsRegular.gear,
        null,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SettingsScreen(onDataReset: onChanged),
          ),
        ),
      ),
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppSectionHeader(
              title: AppLocalizations.of(context)!.toolsOtherFeature,
              onOpenMenu: onOpenMenu,
              onOpenNotifications: onOpenNotifications,
              hasUnreadNotifications: hasUnreadNotifications,
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.95,
                ),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return _ToolCard(
                    item: item,
                    onTap: item.page == null && item.onTap == null
                        ? null
                        : item.onTap ??
                              () => Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => item.page!),
                              ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Tool {
  final String title;
  final IconData icon;
  final Widget? page;
  final VoidCallback? onTap;

  const _Tool(this.title, this.icon, this.page, {this.onTap});
}

class _ToolCard extends StatelessWidget {
  final _Tool item;
  final VoidCallback? onTap;

  const _ToolCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Material(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SolidIconBadge(icon: item.icon, color: colors.accent),
              const SizedBox(height: 10),
              Text(
                item.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colors.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
