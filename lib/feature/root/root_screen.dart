import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/theme_extensions.dart';
import '../../gen/assets.gen.dart';

class RootScreen extends StatelessWidget {
  const RootScreen({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: false,
      body: Stack(
        children: [
          navigationShell,
          Positioned(
            bottom: 20,
            left: 19,
            right: 19,
            child: Container(
              padding: const EdgeInsets.only(top: 26, bottom: 31),
              decoration: BoxDecoration(
                color: context.color.background,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  width: 0.5,
                  color: context.color.background2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: context.color.mainText.withValues(alpha: 0.15),
                    blurRadius: 6.1,
                    spreadRadius: 0,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  InkWell(
                    onTap: () => navigationShell.goBranch(0),
                    child: Assets.icons.news.svg(
                      colorFilter:
                          navigationShell.currentIndex == 0
                              ? ColorFilter.mode(
                                context.color.primary,
                                BlendMode.srcIn,
                              )
                              : null,
                    ),
                  ),
                  InkWell(
                    onTap: () => navigationShell.goBranch(1),
                    child: Assets.icons.favouriteNews.svg(
                      colorFilter:
                          navigationShell.currentIndex == 1
                              ? ColorFilter.mode(
                                context.color.primary,
                                BlendMode.srcIn,
                              )
                              : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
