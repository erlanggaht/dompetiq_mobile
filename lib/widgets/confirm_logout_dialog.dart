import 'package:flutter/material.dart';
import 'package:dompetiq/l10n/generated/app_localizations.dart';

Future<bool> confirmLogout(
  BuildContext context, {
  String actionLabel = 'Log out',
}) async {
  return await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(actionLabel),
          content: Text('Are you sure you want to $actionLabel?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(AppLocalizations.of(context)!.commonCancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(actionLabel),
            ),
          ],
        ),
      ) ??
      false;
}
