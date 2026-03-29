import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../../Services/dio_service.dart';
import '../../../const/urls.dart';

Future<Map<String, dynamic>> getAllCurrencies(
    String search,
    int page,
    ) async {
  final dio.Dio di = Get.find<DioService>().dio;

  final response = await di.get(
    kCurrenciesUrl,
    queryParameters: {
      'isPaginated': '1',
      'perPage': 5,
      'page': page,
      'search': search,
    },
  );

  return {
    'data': response.data['data']['data'] ?? [],
    'total': response.data['data']['total'] ?? 0,
  };
}



