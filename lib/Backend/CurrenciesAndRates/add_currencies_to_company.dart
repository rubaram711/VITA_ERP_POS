import 'package:dio/dio.dart' as dio;
import '../../../Services/dio_service.dart';
import '../../../const/urls.dart';



Future<dynamic> addCurrenciesToCompany(String fromCurrencyId, List currenciesIdsList) async {
  final dio.Dio di = DioService().dio;

  final dio.FormData formData = dio.FormData.fromMap({});

  for (int i = 0; i < currenciesIdsList.length; i++) {
    formData.fields.add(
      MapEntry("currency_ids[$i]", currenciesIdsList[i].toString()),
    );
  }

  final dio.Response response = await di.post(
    kCompanyCurrenciesUrl,
    data: formData,
  );

  return response.data ?? [];
}

