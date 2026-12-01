import 'package:flutter/material.dart';
import 'package:dompetiq/l10n/generated/app_localizations.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

const _categoryStyles = {
  'SALARY': (PhosphorIconsFill.briefcase, Color(0xFF3B62FF)),
  'BUSINESS': (PhosphorIconsFill.storefront, Color(0xFF6366F1)),
  'INVESTMENT': (PhosphorIconsFill.chartLineUp, Color(0xFF0D9488)),
  'OTHER_INCOME': (PhosphorIconsFill.wallet, Color(0xFF16A34A)),
  'FOOD': (PhosphorIconsFill.forkKnife, Color(0xFFF59E0B)),
  'SHOP': (PhosphorIconsFill.shoppingBag, Color(0xFFA855F7)),
  'TRAVEL': (PhosphorIconsFill.airplaneTakeoff, Color(0xFF06B6D4)),
  'EDUCATION': (PhosphorIconsFill.graduationCap, Color(0xFF8B5CF6)),
  'EMERGENCY': (PhosphorIconsFill.firstAidKit, Color(0xFFEF4444)),
  'OTHER_SPENDING': (PhosphorIconsFill.receipt, Color(0xFF64748B)),
};

(IconData, Color)? categoryStyle(String name) =>
    _categoryStyles[name.toUpperCase().replaceAll(' ', '_')];

String categoryLabel(BuildContext context, String name) {
  final l = AppLocalizations.of(context)!;
  switch (name.toUpperCase().replaceAll(' ', '_')) {
    case 'SALARY':
      return l.categorySalary;
    case 'BUSINESS':
      return l.categoryBusiness;
    case 'INVESTMENT':
      return l.categoryInvestment;
    case 'OTHER_INCOME':
      return l.categoryOtherIncome;
    case 'FOOD':
      return l.categoryFood;
    case 'SHOP':
      return l.categoryShop;
    case 'TRAVEL':
      return l.categoryTravel;
    case 'EDUCATION':
      return l.categoryEducation;
    case 'EMERGENCY':
      return l.categoryEmergency;
    case 'OTHER_SPENDING':
      return l.categoryOtherSpending;
    default:
      return name;
  }
}
