import 'package:dio/dio.dart' as dio;
import '../../../Services/dio_service.dart';
import '../../../const/urls.dart';

Future<dynamic> convertBetweenCurrencies(
    String fromCurrencyId,
    String toCurrencyId,
    String amount,
    String companyId,
    ) async {
  final dio.Dio di = DioService().dio;

  try {
    final dio.FormData formData = dio.FormData.fromMap({
      "from_currency_id": fromCurrencyId,
      "to_currency_id": toCurrencyId,
      "amount": amount,
      "company_id": companyId,
    });

    final dio.Response response = await di.post(
      kConvertCurrenciesUrl,
      data: formData,
    );

    return response.data ?? {'success': false};
  } on dio.DioException catch (e) {
    // لو السيرفر رجع 500 أو 400
    if (e.response != null) {
      return {
        'success': false,
        'status_code': e.response?.statusCode,
        'message': e.response?.data ?? 'Server error'
      };
    } else {
      // مشكلة اتصال / نت
      return {
        'success': false,
        'message': 'Network error'
      };
    }
  } catch (e) {
    return {
      'success': false,
      'message': 'Unexpected error'
    };
  }
}

// import 'package:dio/dio.dart' as dio;
// import '../../../Services/dio_service.dart';
// import '../../../const/urls.dart';
//
//
//
// Future<dynamic> convertBetweenCurrencies(String fromCurrencyId, String toCurrencyId, String amount, String companyId) async {
//   final dio.Dio di = DioService().dio;
//
//   final dio.FormData formData = dio.FormData.fromMap({
//     "from_currency_id": fromCurrencyId,
//     "to_currency_id": toCurrencyId,
//     "amount": amount,
//     "company_id": companyId,
//   });
//
//   final dio.Response response = await di.post(
//     kConvertCurrenciesUrl,
//     data: formData,
//   );
//
//   return response.data ?? [];
// }

