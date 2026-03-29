import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../Models/company_headers_model.dart';
import '../../Services/dio_service.dart';
import '../../const/urls.dart';

Future<List<CompanyHeaders>> getAllHeaders() async {
  final dio.Dio client = Get.find<DioService>().dio;

  try {
    final dio.Response response = await client.get(
      kHeadersUrl,
    );

    final List list = response.data['data'] ?? [];

    return list.map((e) => CompanyHeaders.fromJson(e)).toList();
  } on dio.DioException catch (_) {
    return [];
  }
}



