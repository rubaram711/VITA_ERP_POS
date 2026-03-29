import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vita_pos/Widgets/reusable_close_widget.dart';

import '../Controllers/theme_controller.dart';
import '../const/colors.dart';

class DialogTitle extends StatelessWidget {
  const DialogTitle({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    final ThemeController themeCtrl = Get.find();
    return Text(
      text,
      style: TextStyle(
          fontWeight: FontWeight.bold,
          color: themeCtrl.isDarkMode.value?Colors.white:TypographyColor.titleTable,
          fontSize: 16),
    );
  }
}

class ReusableHeaderOfEveryDialog extends StatelessWidget {
  const ReusableHeaderOfEveryDialog({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return   Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        DialogTitle(text: title),
        ReusableCloseWidget()
      ],
    );
  }
}