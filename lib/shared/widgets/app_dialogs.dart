import 'package:flutter/material.dart';

Future<void> showAppErrorDialog(BuildContext context, String message) => showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Something went wrong'),
        content: Text(message),
        actions: <Widget>[TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('OK'))],
      ),
    );
