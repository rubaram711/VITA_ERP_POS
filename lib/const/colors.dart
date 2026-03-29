import 'package:flutter/material.dart';
class Primary {

  static  Color p0 = const Color(0xffFFFFFF);
  static  Color pg = const Color(0xffFAFAFD);


  static const Color primary = Color(0xFF6F00BB); // Violet Purple
  // static const Color primary = Color(0xFF9B00FF); // Violet Purple
  static const Color primaryHover = Color(0xFF8500DD); // Hover
  static const Color primaryActive = Color(0xFF6F00BB); // Active


  static const Color p10 = Color(0xFFF3E6FF);
  static const Color p20 = Color(0xFFE0BFFF);
  static const Color p30 = Color(0xFFCC99FF);

  static const Color cyanGlow = Color(0xFF0AF7F7);
  static const Color electricBlue = Color(0xFF0077FF);
  static const Color magentaPop = Color(0xFFF10AF5);


  static const Color black = Color(0xFF1C012D);
  // static const Color black = Color(0xFF343434);
  static const Color underDescription = Color(0xFF4A4A4A);
}


class TypographyColor{
  static  Color searchBar = const Color(0xffFAFAFA);
  static  Color textTable = const Color(0xff868686);
  static  Color titleTable = const Color(0xff535353);
}

class Others{
  // static  Color menuBg = const Color(0xffF9F9F9);
  static  Color menuBg = lighten(Primary.p10,0.035);
  static  Color divider = const Color(0xffDEDEDE);
  static  Color btnBg = const Color(0xffF4F4F4);
  static Color iconColor=const Color(0xffE3E3E3);
  static Color borderColor=const Color(0xffC4C4C4);
  static Color fieldBorderColor=const Color(0xffE2E2E2);
  static Color orangeStatusColor=const Color(0xffFFAE00);
  static Color greenStatusColor=const Color(0xff1CC600);
  static Color redStatusColor=const Color(0xffDB2323);
  static Color searchHighlight=const Color(0xffFFE5B2);
  static Color searchYellowHighlight= lighten(Color(0xffFFAE00),0.1);
  static Color readyColor=const Color(0xff65C466);
  static Color progressColor=const Color(0xffF19C38);
  static Color bg=const Color(0xffF7F7F8);
  static Color priceColor=const Color(0xff97A7BA);
  static Color btnColor=const Color(0xffF0F0F0);
  static Color btnIconColor=const Color(0xff0805BB);

}



class BrandColors {
  // Primary Palette from the new identity
  static const Color cyanGlow = Color(0xFF0AF7F7);
  static const Color electricBlue = Color(0xFF0077FF);
  static const Color magentaPop = Color(0xFFF10AF5);
  static const Color violetPurple = Color(0xFF9B00FF);
  static const Color black = Color(0xFF000000);


  static const Color n10 = Color(0xFFF5F5F5);
  static const Color n20 = Color(0xFFE5E5E5);
  static const Color n30 = Color(0xFFD6D6D6);
  static const Color n40 = Color(0xFFC6C6C6);
  static const Color n50 = Color(0xFFB6B6B6);
  static const Color n60 = Color(0xFFA6A6A6);
  static const Color n70 = Color(0xFF959595);
  static const Color n80 = Color(0xFF6F6F6F);
  static const Color n90 = Color(0xFF3A3A3A);
  static const Color n100 = Color(0xFF000000);
}


class UIColors {
  // Revised background colors to match the futuristic/dark theme
  static const Color surface = Color(0xFF0D0D0D);
  static const Color surfaceLight = Color(0xFF1A1A1A);
  static const Color border = BrandColors.n40;
  static const Color divider = BrandColors.n30;

  // Buttons
  static const Color buttonPrimary = BrandColors.electricBlue;
  static const Color buttonPrimaryHover = Color(0xFF006AE6);
  static const Color buttonPrimaryActive = Color(0xFF005FCC);

  static const Color buttonSecondary = BrandColors.violetPurple;
  static const Color buttonSecondaryHover = Color(0xFF8900E0);
  static const Color buttonSecondaryActive = Color(0xFF7600C0);

  // Status colors
  static const Color success = Color(0xFF00D37F);
  static const Color warning = Color(0xFFFFAE00);
  static const Color error = Color(0xFFFF3B3B);
}


Color lighten(Color color, [double amount = .1]) {
  final hsl = HSLColor.fromColor(color);
  final hslLight = hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));
  return hslLight.toColor();
}

Color darken(Color color, [double amount = .1]) {
  final hsl = HSLColor.fromColor(color);
  final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
  return hslDark.toColor();
}




final Color redColor = Colors.red[700]!;
