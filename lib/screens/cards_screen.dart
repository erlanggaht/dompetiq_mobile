import 'package:flutter/material.dart';
import 'package:dompetiq/core/network/server_error.dart';
import 'package:dompetiq/core/app_theme.dart';
import 'package:dompetiq/l10n/generated/app_localizations.dart';
import 'package:dompetiq/feat/card/card_service.dart';
import 'package:dompetiq/feat/transaction/transaction_service.dart';
import 'package:dompetiq/screens/card_detail_screen.dart';
import 'package:dompetiq/widgets/app_bottom_nav.dart';
import 'package:dompetiq/widgets/card_visual.dart';
import 'package:dompetiq/widgets/app_section_header.dart';

class CardsScreen extends StatefulWidget {
  final VoidCallback? onChanged;
  final VoidCallback? onOpenMenu;
  final VoidCallback? onOpenNotifications;
  final bool hasUnreadNotifications;
  final bool showBottomNav;
  final ValueChanged<bool>? onServerError;

  const CardsScreen({
    super.key,
    this.onChanged,
    this.onOpenMenu,
    this.onOpenNotifications,
    this.hasUnreadNotifications = false,
    this.showBottomNav = false,
    this.onServerError,
  });

  @override
  State<CardsScreen> createState() => CardsScreenState();
}

class CardsScreenState extends State<CardsScreen> {
  final _service = CardService();
  List<Map<String, dynamic>> _cards = [];
  List<Map<String, dynamic>> _accounts = [];
  int? _primaryId;
  bool _loading = true;
  bool _addingCard = false;
  bool _hasData = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (!_hasData) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final data = await _service.load();
      final primaryData = await _service.load(isPrimary: true);
      final raw = data['cardInfomation'];
      final cards = raw is List
          ? raw.cast<Map<String, dynamic>>()
          : raw is Map
          ? [raw.cast<String, dynamic>()]
          : <Map<String, dynamic>>[];
      if (!mounted) return;
      setState(() {
        _cards = cards;
        final primary = primaryData['cardInfomation'];
        _primaryId = primary is Map
            ? (primary['rekeningUserId'] as num?)?.toInt()
            : null;
        _loading = false;
        _hasData = true;
        _error = null;
      });
      widget.onServerError?.call(false);
    } catch (e) {
      if (!mounted) return;
      final serverError = isServerConnectionError(e);
      widget.onServerError?.call(serverError);
      final message = e.toString().replaceFirst('Exception: ', '');
      if (_hasData) {
        setState(() => _loading = false);
        if (!serverError) _message(message);
      } else {
        setState(() {
          _loading = false;
          _error = message;
        });
      }
    }
  }

  Future<void> reload() => _load();

  void _message(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<void> _addCard() async {
    if (_addingCard) return;
    setState(() => _addingCard = true);
    try {
      _accounts = await _service.availableAccounts();
      final existing = _cards.map((e) => e['name']).toSet();
      final choices = _accounts
          .where((e) => !existing.contains(e['name']))
          .toList();
      if (!mounted) return;
      final selected = await showModalBottomSheet<Map<String, dynamic>>(
        context: context,
        builder: (context) {
          var selecting = false;
          return SafeArea(
            child: ListView(
              shrinkWrap: true,
              children: [
                const ListTile(
                  title: Text(
                    'Add card',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                for (final account in choices)
                  ListTile(
                    enabled: !selecting,
                    title: Text(account['name'] as String? ?? ''),
                    onTap: () {
                      if (selecting) return;
                      selecting = true;
                      Navigator.pop(context, account);
                    },
                  ),
                if (choices.isEmpty)
                  ListTile(title: Text(AppLocalizations.of(context)!.cardsNoCards)),
              ],
            ),
          );
        },
      );
      if (selected == null) return;
      await _service.add(
        accountId: selected['id'] as int,
        name: selected['name'] as String,
      );
      TransactionService.clearOptionsCache();
      await _load();
      widget.onChanged?.call();
    } catch (e) {
      _message(e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _addingCard = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      bottomNavigationBar: widget.showBottomNav
          ? AppBottomNav(onHome: () => Navigator.pop(context))
          : null,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                AppSectionHeader(
                  title: AppLocalizations.of(context)!.cardsTitle,
                  onOpenMenu: widget.onOpenMenu,
                  onOpenNotifications: widget.onOpenNotifications,
                  hasUnreadNotifications: widget.hasUnreadNotifications,
                ),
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
                                  child: Text(AppLocalizations.of(context)!.commonRetry),
                                ),
                              ],
                            ),
                          ),
                        )
                      : _cards.isEmpty
                      ? Center(child: Text(AppLocalizations.of(context)!.cardsNoCards))
                      : RefreshIndicator(
                          onRefresh: _load,
                          child: ListView.builder(
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
                            itemCount: _cards.length,
                            itemBuilder: (context, index) {
                              final card = _cards[index];
                              final primary =
                                  card['rekeningUserId'] == _primaryId;
                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                decoration: BoxDecoration(
                                  color:
                                      Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? colors.border
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: colors.ink.withValues(alpha: 0.05),
                                      blurRadius: 12,
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(16),
                                    onTap: () async {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => CardDetailScreen(
                                            card: card,
                                            index: index,
                                            cards: _cards,
                                          ),
                                        ),
                                      );
                                      _load();
                                      widget.onChanged?.call();
                                    },
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(16),
                                          child: CardVisual(
                                            name:
                                                card['name'] as String? ??
                                                'Card',
                                            last4: '${card['last4'] ?? ''}',
                                            saldo:
                                                (card['saldo'] as num?)
                                                    ?.toInt() ??
                                                0,
                                            isActive: card['isActive'] == true,
                                            index: index,
                                            compact: true,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.fromLTRB(
                                            16,
                                            0,
                                            16,
                                            14,
                                          ),
                                          child: Row(
                                            children: [
                                              Text(
                                                card['isActive'] == true
                                                    ? 'Active'
                                                    : 'Inactive',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: colors.grey,
                                                ),
                                              ),
                                              if (primary) ...[
                                                const SizedBox(width: 8),
                                                Text(
                                                  'Primary',
                                                  style: TextStyle(
                                                    color: colors.accent,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                              ],
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                ),
              ],
            ),
          ),
          if (!_loading && _error == null)
            Positioned(
              left: 0,
              right: 0,
              bottom: 104,
              child: Center(
                child: FilledButton.icon(
                  onPressed: _addingCard ? null : _addCard,
                  icon: const Icon(Icons.add, size: 16),
                  label: Text(_addingCard ? AppLocalizations.of(context)!.commonLoading : AppLocalizations.of(context)!.cardsAddCard),
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.accent,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                    elevation: 5,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    minimumSize: const Size(0, 40),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: const StadiumBorder(),
                    textStyle: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
