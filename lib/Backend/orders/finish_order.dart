import 'package:dio/dio.dart' as dio;
import '../../../Services/dio_service.dart';
import '../../../const/urls.dart';
import '../../Models/Orders/order_model.dart';

Future finishOrder(
  String roleName,
  String cashTrayId,
  String orderId,
  List<Payments> cashingMethods,
  String usdChange,
  String otherCurrencyChange,
  String usdRemaining,
  String otherCurrencyRemaining,
  String clientId,
  String sessionId,
  String carId,
) async {
  final dio.Dio di = DioService().dio;

  Map<String, dynamic>  body={
    'pos_invoice_id':orderId,
    'pos_session_id': sessionId,
    'pos_cash_tray_id': cashTrayId,


    "change_total": usdChange,
    // "posCurrencyChange": Decimal.parse(otherCurrencyChange),
    "remaining_total": usdRemaining,
    // "posCurrencyRemaining": Decimal.parse(otherCurrencyRemaining),
    // 'roleName': roleName,

  };
  if(clientId.isNotEmpty){
    body.addAll({"client_id": clientId,});
  }
  if(carId.isNotEmpty){
    body.addAll({'car_id': carId,});
  }
  final dio.FormData formData = dio.FormData.fromMap(body);


  for (int i = 0; i < cashingMethods.length; i++) {
      formData.fields.addAll([
        MapEntry("payments[$i][cashing_method_id]", '${cashingMethods[i].cashingMethod!.id}'),
        MapEntry(
          "payments[$i][currency_id]",
          '${cashingMethods[i].currency!.id}',
        ),
        MapEntry(
          "payments[$i][amount]",
          '${cashingMethods[i].amount}',
        ),
        MapEntry(
          "payments[$i][exchange_rate]",
          '${cashingMethods[i].exchangeRate}',
        ),
        MapEntry(
          "payments[$i][pos_session_id]",
          sessionId,
        ),MapEntry(
          "payments[$i][pos_cash_tray_id]",
          cashTrayId,
        ),
      ]);
  }

  final dio.Response response = await di.post(kFinishOrderUrl, data: formData);

  return response.data ??  {
    'success': false,
    'message': 'Something went wrong',
  };
}
