import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../../Services/dio_service.dart';
import '../../../const/urls.dart';

Future<List<dynamic>> getCategories(String search) async {
  final dio.Dio client = Get.find<DioService>().dio;

  try {
    final dio.Response response = await client.get(
      kCategoriesUrl,
      queryParameters: {
        'isPaginated': '0',
        'search': search,
      },
    );

    return response.data['data'] ?? [];
  } on dio.DioException catch (_) {
    return [];
  }
}




