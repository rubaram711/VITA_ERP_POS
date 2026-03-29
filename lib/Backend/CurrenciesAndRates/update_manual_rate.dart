import 'package:dio/dio.dart' as dio;
import '../../../Services/dio_service.dart';
import '../../../const/urls.dart';



Future<dynamic> addOrUpdateManualRate(bool isItUpdate,String fromCurrencyId, String toCurrencyId, String rate) async {
  final dio.Dio di = DioService().dio;

  final dio.FormData formData = dio.FormData.fromMap({
    "from_currency_id": fromCurrencyId,
    "to_currency_id": toCurrencyId,
    "rate": rate,
  });

  final dio.Response response = await di.post(
    isItUpdate?kUpdateManualRateUrl:kAddManualRateUrl,
    data: formData,
  );

  return response.data ?? [];
}

