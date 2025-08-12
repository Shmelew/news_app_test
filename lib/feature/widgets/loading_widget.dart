import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/theme/theme_extensions.dart';

class AppLoaderWidget extends StatelessWidget {
  const AppLoaderWidget({this.color, super.key});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Platform.isAndroid
        ? CircularProgressIndicator(color: color ?? context.color.primary)
        : CupertinoActivityIndicator();
  }
}
