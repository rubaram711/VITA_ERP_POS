import 'package:dio/dio.dart' as dio;
import '../../../const/urls.dart';
import '../../../Services/dio_service.dart';
import '../../Models/CashTray/cash_tray_balance_model.dart';


Future  closeCashTray(
    String id,
    List<CashTrayBalance> cashTrayBalance,
    ) async {
  final dio.Dio di = DioService().dio;
  dio.FormData formData = dio.FormData.fromMap({});

  for (int i = 0; i < cashTrayBalance.length; i++) {
    formData.fields.addAll([
      MapEntry(
        "counted_balances[$i][amount]",
        '${cashTrayBalance[i].declaredClosingAmount}',
      ),
      MapEntry(
        "counted_balances[$i][currency_id]",
        '${cashTrayBalance[i].currencyId}',
      ),
    ]);
  }
  final dio.Response response = await di.post(
    '$kCloseCashTrayUrl/$id',
    data: formData,
  );
  return response.data;
}
