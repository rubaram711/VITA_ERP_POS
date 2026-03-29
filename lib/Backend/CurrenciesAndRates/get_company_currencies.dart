import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../../Services/dio_service.dart';
import '../../../const/urls.dart';

Future<List<Map<String, dynamic>>> getCompanyCurrencies({bool isDefault=false}) async {
  final dio.Dio di = Get.find<DioService>().dio;

  try {
    final dio.Response response = await di.get(
      kCompanyCurrenciesUrl,
      queryParameters: {
        'default':isDefault?'1':'0'
      },
    );

    return List<Map<String, dynamic>>.from(
      response.data['data'] ?? [],
    );
  } on dio.DioException catch (_) {
    return [];
  }
}

