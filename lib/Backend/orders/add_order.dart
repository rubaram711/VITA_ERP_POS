import 'package:dio/dio.dart' as dio;
import 'package:get_storage/get_storage.dart';
import '../../../Services/dio_service.dart';
import '../../../const/urls.dart';
import '../../Models/Orders/order_model.dart';

Future<dynamic> addOrder(
    Map<String,OrderLines> items,
  String usdTaxValue,
  String usdDiscountValue,
  String otherCurrencyTaxValue,
  String otherCurrencyDiscountValue,
  String usdTotal,
  String otherCurrencyTotal,
  String discountTypeId,
  String sessionId,
  String note,
  bool isDiscountIsGranted,
  String clientId,
  String cashTrayId,
  String totalDiscountAsPercent,
  String carId,
  String currencyId,
  String exchangeRate,
) async {
  final dio.Dio di = DioService().dio;
  final box = GetStorage();
  String posTerminalId = box.read('selected_pos_id');

  Map<String, dynamic> body = {
    'pos_cash_tray_id': cashTrayId,
    "client_id": clientId,
    'currency_id': currencyId,
    'exchange_rate': exchangeRate,
    "pos_terminal_id": posTerminalId,
    'car_id': carId,
    "session_id": sessionId,
    "discount_id": discountTypeId == '-2'
        ? '0'
        : isDiscountIsGranted
        ? ''
        : discountTypeId,


    "tax_total": usdTaxValue,
    "discount_total":
        isDiscountIsGranted || discountTypeId == '-2' ? '0' : usdDiscountValue,
    // "posCurrencyTaxValue": otherCurrencyTaxValue,
    // "posCurrencyDiscountValue": isDiscountIsGranted || discountTypeId == '-2'
    //     ? '0'
    //     : otherCurrencyDiscountValue,
    "subtotal": usdTotal,//todo check its before discount
    "grand_total": usdTotal,
    // "posCurrencyTotal": otherCurrencyTotal,

    "note": note,
    'primaryCurrencyGrantedDiscount': isDiscountIsGranted
        ? usdDiscountValue
        : '0',
    'posCurrencyGrantedDiscount': isDiscountIsGranted
        ? otherCurrencyDiscountValue
        : '0',
    'custom_discount_total':  discountTypeId == '0' ? usdDiscountValue:'0',
    'remaining_total':'0',
    'change_total':'0',
  };
  if (discountTypeId == '-2') {
    body.addAll({
      'customDiscountPercentage': totalDiscountAsPercent,
      'posCurrencyCustomDiscountValue': otherCurrencyDiscountValue,
    });
  }
  final dio.FormData formData = dio.FormData.fromMap(body);

  var itemsKeys = items.keys.toList();

  for (int i = 0; i < itemsKeys.length; i++) {
    formData.fields.addAll([
      MapEntry("lines[$i][item_id]", '${items[itemsKeys[i]]!.itemId}'),
      MapEntry(
        "lines[$i][quantity]",
        '${items[itemsKeys[i]]!.quantity}',
      ),
      MapEntry("lines[$i][unit_price]", '${items[itemsKeys[i]]!.unitPrice}'),
      MapEntry("lines[$i][tax_value]", items[itemsKeys[i]]!.taxValue??''),
      MapEntry(
        "lines[$i][discount_value]",
        items[itemsKeys[i]]!.discountValue??'',
      ),
      MapEntry(
        "lines[$i][discount_id]",
        '${items[itemsKeys[i]]!.discountId??''}',
      ),
      MapEntry(
        "lines[$i][custom_discount_value]",
        items[itemsKeys[i]]!.customDiscountValue??'',
      ),
    ]);
  }

  final dio.Response response = await di.post(kOrdersUrl, data: formData);

  return response.data['data'] ?? 'error';
}
