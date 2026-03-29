import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../Models/Client/client_model.dart';
import '../../Services/dio_service.dart';
import '../../const/urls.dart';

Future<List<ClientModel>> getAllClients({
  required String search,
  required int currentPage,
}) async {
  final dio.Dio client = Get.find<DioService>().dio;

  try {
    final dio.Response response = await client.get(
      kClientUrl,
      queryParameters: {
        'name': search,
        'isPaginated': 1,
        'perPage': 20,
        'page': currentPage,
      },
    );

    final List list = response.data['data']['data'] ?? [];

    return list.map((e) => ClientModel.fromJson(e)).toList();
  } on dio.DioException catch (_) {
    return [];
  }
}

