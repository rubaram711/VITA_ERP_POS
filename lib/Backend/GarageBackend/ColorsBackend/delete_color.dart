import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../../Services/dio_service.dart';
import '../../../const/urls.dart';

Future<dynamic> deleteColor(String id) async {
  final dio.Dio client = Get.find<DioService>().dio;

  try {
    final dio.Response response = await client.delete('$kCarColorsTermsUrl/$id');
    return response.data;
  } on dio.DioException catch (e) {
    return e.response?.data ?? {'success': false, 'message': 'Something went wrong'};
  }
}

