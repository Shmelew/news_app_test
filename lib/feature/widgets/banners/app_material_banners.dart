import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/theme/theme_extensions.dart';

class AppBanner {
  static void showErrorBanner(BuildContext context, String text) {
    hideBanner(context);
    ScaffoldMessenger.of(context).showMaterialBanner(
      MaterialBanner(
        backgroundColor: context.color.mainRed,
        content: Text(
          text,
          style: context.text.s17w400.copyWith(color: context.color.white),
        ),
        actions: [const SizedBox.shrink()],
        onVisible: () {
          Timer(Duration(seconds: 5), () {
            hideBanner(context);
          });
        },
      ),
    );
  }

  static void showErrorShack(BuildContext context, String text) {
    hideSnask(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: context.color.mainRed,
        onVisible: () {
          Timer(Duration(seconds: 5), () {
            hideSnask(context);
          });
        },
        content: Text(
          text,
          style: context.text.s17w400.copyWith(color: context.color.white),
        ),
      ),
    );
  }

  static void hideSnask(BuildContext context) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
  }

  static void hideBanner(BuildContext context) {
    ScaffoldMessenger.of(context).hideCurrentMaterialBanner();
  }
}
