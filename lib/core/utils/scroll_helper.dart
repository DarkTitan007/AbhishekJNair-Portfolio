import 'package:flutter/material.dart';

class ScrollHelper {
  static Future<void> scrollTo(
      GlobalKey key) async {
    final context =
        key.currentContext;

    if (context == null) return;

    await Scrollable.ensureVisible(
      context,
      duration: const Duration(
        milliseconds: 700,
      ),
      curve: Curves.easeInOut,
    );
  }
}