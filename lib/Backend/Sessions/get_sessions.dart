import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../Services/dio_service.dart';
import '../../const/urls.dart';

Future<List<dynamic>> getAllSessions(String search, int currentPage) async {
  final dio.Dio client = Get.find<DioService>().dio;
  final box = GetStorage();
  String posTerminalId = box.read('selected_pos_id');
  try {

    final dio.Response response = await client.get(
      kSessionsUrl,
      queryParameters: currentPage == -1
          ? {
              'isPaginated': '0',
              'search': search,
              // 'onlyClosed': '1',
              'posTerminalId': posTerminalId,
            }
          : {
              'search': search,
              'isPaginated': '1',
              'perPage': 20,
              'page': currentPage,
              'posTerminalId': posTerminalId,
              // 'onlyClosed': '1',
            },
    );

    return response.data['data']['data'] ?? [];
  } on dio.DioException catch (_) {
    return [];
  }
}
