import 'package:flutter/material.dart';

class Notifications {
  Notifications._();

  static void showError(BuildContext context, String error) {
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    scaffoldMessenger.hideCurrentSnackBar();

    scaffoldMessenger.showSnackBar(
      SnackBar(
        content: Text(error),
        showCloseIcon: true,
        backgroundColor: Theme.of(context).colorScheme.onErrorContainer,
      ),
    );
  }
}
