import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../const/colors.dart';


class ReusableCloseWidget extends StatelessWidget {
  const ReusableCloseWidget ({super.key});

  @override
  Widget build(BuildContext context) {
    return  InkWell(
      borderRadius: BorderRadius.all(Radius.circular(15)),
      onTap: () {
        Get.back();
      },
      child: CircleAvatar(
        backgroundColor: Primary.primary,
        radius: 15,
        child: const Icon(
          Icons.close_rounded ,
          color: Colors.white,
          size: 20,
        ),
      ),
    );
  }
}



