import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../../Services/dio_service.dart';
import '../../../const/urls.dart';

Future<Map<String, List<Map<String, dynamic>>>> getCompanyRates(String id) async {
  final dio.Dio di = Get.find<DioService>().dio;

  try {
    final dio.Response response = await di.get(
      '$kCompanyRatesUrl/$id',
    );

    final data = response.data['data'];

    final manualRates =
    List<Map<String, dynamic>>.from(data['manual_rates'] ?? []);

    final autoRates =
    List<Map<String, dynamic>>.from(data['auto_rates'] ?? []);

    return {
      'manual_rates': manualRates,
      'auto_rates': autoRates,
      'rates': [
        ...manualRates,
        ...autoRates,
      ],
    };
  } on dio.DioException catch (_) {
    return {
      'manual_rates': [],
      'auto_rates': [],
      'rates': [],
    };
  }
}


