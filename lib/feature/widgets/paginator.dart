import 'package:flutter/material.dart';

import '../../core/theme/theme_extensions.dart';

class AppPaginator extends StatelessWidget {
  const AppPaginator({
    super.key,
    required this.onNext,
    required this.isLoading,
    required this.child,
  });

  final Widget child;
  final bool isLoading;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return NotificationListener(
      child: Stack(
        children: [
          Positioned.fill(child: child),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child:
                isLoading
                    ? LinearProgressIndicator(color: context.color.primary)
                    : const SizedBox.shrink(),
          ),
        ],
      ),
      onNotification: (notification) {
        if (notification is ScrollNotification) {
          if (notification.metrics.extentAfter == 0) {
            onNext();
          }
        }
        return false;
      },
    );
  }
}
