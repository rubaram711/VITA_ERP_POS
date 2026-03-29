import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../Services/dio_service.dart';
import '../../const/urls.dart';

Future<List<dynamic>> getAllOrders(String search,String filter,
    int currentPage,
    ) async {
  final dio.Dio client = Get.find<DioService>().dio;

  try {
    final dio.Response response = await client.get(
        kOrdersUrl,
        queryParameters:   currentPage == -1
            ? {
          'isPaginated': '0',
          'search': search,
          'searchByStatus': filter,
        }
            : {
          'search': search,
          'isPaginated': '1',
          'perPage': 20,
          'page': currentPage,
          'searchByStatus': filter,
        }
    );

    return response.data['data'] ?? [];
  } on dio.DioException catch (_) {
    return [];
  }
}




