import 'package:dio/dio.dart' as dio;
import 'package:get_storage/get_storage.dart';
import '../../../const/urls.dart';
import '../../../Services/dio_service.dart';
import '../../Models/CashTray/cash_tray_balance_model.dart';

Future openCashTray(
  String sessionId,
  List<CashTrayBalance> cashTrayBalance,
) async {
  final box = GetStorage();
  String posTerminalId = box.read('selected_pos_id');
  final dio.Dio di = DioService().dio;
  dio.FormData formData = dio.FormData.fromMap({
    'pos_terminal_id': posTerminalId,
  });
  for (int i = 0; i < cashTrayBalance.length; i++) {
    formData.fields.addAll([
      MapEntry(
        "opening_balances[$i][amount]",
        '${cashTrayBalance[i].openingAmount??0}',
      ),
      MapEntry(
        "opening_balances[$i][currency_id]",
        '${cashTrayBalance[i].currencyId}',
      ),
    ]);
  }

  final dio.Response response = await di.post(
    '$kCashTrayUrl/$sessionId',
    data: formData,
  );
  return response.data;
}
