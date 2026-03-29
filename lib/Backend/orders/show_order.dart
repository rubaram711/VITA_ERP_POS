import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../Services/dio_service.dart';
import '../../const/urls.dart';

Future<Map<String, dynamic>> showOrder(String id) async {
  final dio.Dio di = Get.find<DioService>().dio;

  try {
    final dio.Response response = await di.get(
      '$kShowOrdersUrl/$id',
    );

    return response.data ?? {
      'success': false,
      'message': 'Something went wrong',
    };
  } on dio.DioException catch (_) {
    return {
      'success': false,
      'message': 'Something went wrong',
    };
  }
}





