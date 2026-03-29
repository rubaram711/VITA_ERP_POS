
import 'dart:math';

import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../Models/Item/item_model.dart';
import '../Models/currency_model.dart';
import '../Models/taxation_groups_model.dart';
bool isValidEmail(String email) {
  final emailRegex = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+-/=?^_`{|}~]+\.[a-zA-Z]+",
  );
  return emailRegex.hasMatch(email);
}

String? emailValidator(String? value) {
  if (value!.isNotEmpty && !isValidEmail(value)) {
    return 'check_format'.tr;
  }
  return null;
}

String formatApiDate(String isoDate) {
  if(isoDate.isEmpty) return '';
  final dateTime = DateTime.parse(isoDate);
  return '${dateTime.year}-'
      '${dateTime.month.toString().padLeft(2, '0')}-'
      '${dateTime.day.toString().padLeft(2, '0')}'
  ;
}

String formatApiDateAndTime(String isoDate) {
  if(isoDate.isEmpty) return '';
  final dateTime = DateTime.parse(isoDate);
  return '${dateTime.year}-'
      '${dateTime.month.toString().padLeft(2, '0')}-'
      '${dateTime.day.toString().padLeft(2, '0')}'
      '  ${dateTime.hour}:'
      '${dateTime.minute}:'
      '${dateTime.second}'
  ;
}

// double? getRateByToCurrencyId(
//     List<CurrencyRates> rates,
//     int toCurrencyId,
//     ) {
//   try {
//     final rateModel = rates.firstWhere(
//           (r) => r.toCurrencyId == toCurrencyId,
//     );
//
//     return double.parse(rateModel.rate ?? '1');
//   } catch (_) {
//     return null;
//   }
// }


TaxRates? getLatestTaxRate(List<TaxRates> taxRates) {
  if (taxRates.isEmpty) return null;

  taxRates.sort(
        (a, b) => DateTime.parse(b.startDate!)
        .compareTo(DateTime.parse(a.startDate!)),
  );

  return taxRates.first;
}

num getFirstMatchedQty(ItemModel selectedItem, String key) {
  if (selectedItem.qtyOnHand == null) return 0;
  if (key == '') return 0;

  if (selectedItem.qtyOnHand!.containsKey(key)) {
    return selectedItem.qtyOnHand![key]!;
  }
  return 0;
}

double getTaxationRate(ItemModel selectedItem) {
  if (selectedItem.taxationGroup == null ) return 0;
  if (selectedItem.taxationGroup?.taxRates  == null) return 0;

  if (selectedItem.taxationGroup!.taxRates!.isNotEmpty) {
    final latestTax = getLatestTaxRate(selectedItem.taxationGroup!.taxRates??[]);

    return customDoubleParse(latestTax?.taxRate??'0');
  }
  return 0;
}

double customDoubleParse(String val){
  if(val.contains(',')){
    val.replaceAll(',', '');
  }
  if(val.isEmpty){
    return 0;
  }
  return double.parse(val);
}

String numberWithComma(String num)
{
RegExp reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
mathFunc(Match match) => '${match[1]},';
String result = num.replaceAllMapped(reg, mathFunc);
return result;
}


String convertTimeZoneToDateAndTime(String timeZone) {
  DateTime dateTime = DateTime.parse(timeZone);
  String formattedDate = DateFormat('dd/MM/yyyy HH:mm:ss').format(dateTime.toLocal());

  return formattedDate; // Output: 04/03/2025 14:29:23
}

// String calculateRateCur1ToCur2(double usdToCur1, double usdToCur2) {
//   if (usdToCur1 == 0) {
//     throw ArgumentError("USD to CUR1 rate cannot be zero.");
//   }
//   return (usdToCur2 / usdToCur1).toString();
// }



double roundUp(double value, int decimalPlaces) {
  // double helper=double.parse(value.toStringAsFixed(decimalPlaces));
  // return helper;
  final factor = pow(10, decimalPlaces);
  return (value * factor).ceil() / factor;
}


String calculateRateCur1ToCur2(double usdToCur1, double usdToCur2) {
  if (usdToCur1 == 0) {
    throw ArgumentError("USD to CUR1 rate cannot be zero.");
  }
  double result =(usdToCur2 / usdToCur1);
  return (result).toString();
}



List<String> generateYears() {
  int currentYear = DateTime.now().year;
  return List<String>.generate(
    currentYear - 1940 + 1,
        (index) => '${1940 + index}',
  ).reversed.toList();
}


bool isToday(String date) {
  final openingDate = DateTime.parse(date);
  final now = DateTime.now();

  return openingDate.year == now.year &&
      openingDate.month == now.month &&
      openingDate.day == now.day;
}



double calculateDiscountPercentage(double originalPrice, double discountValue) {
  print('originalPrice');
  print(originalPrice);
  print(discountValue);
  if (originalPrice == 0) return 0;
  return (discountValue / originalPrice) * 100;
}