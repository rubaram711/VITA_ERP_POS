import 'package:dio/dio.dart' as dio;
import '../../../Services/dio_service.dart';
import '../../../const/urls.dart';



Future<dynamic> getRateToConvertBetweenCurrencies(String fromCurrencyId, String toCurrencyId) async {
  final dio.Dio di = DioService().dio;

  final dio.FormData formData = dio.FormData.fromMap({
    "from_currency_id": fromCurrencyId,
    "to_currency_id": toCurrencyId,
  });

  final dio.Response response = await di.post(
    kGetRateUrl,
    data: formData,
  );

  return response.data ?? [];
}

