import 'package:flutter/material.dart';

import '../../core/theme/theme_extensions.dart';
import '../../gen/assets.gen.dart';

class AppErrorWidget extends StatelessWidget {
  const AppErrorWidget({super.key, this.textError, required this.onPressed});

  final void Function() onPressed;
  final String? textError;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Assets.images.errorBanner.image(),
          const SizedBox(height: 15),
          Text(
            textError ?? 'Something went wrong, try again!',
            style: context.text.s17w400,
          ),
          const SizedBox(height: 15),
          ElevatedButton(
            onPressed: onPressed,
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(context.color.primary),
            ),
            child: Text(
              'Try again',
              style: context.text.s17w400.copyWith(color: context.color.white),
            ),
          ),
        ],
      ),
    );
  }
}
