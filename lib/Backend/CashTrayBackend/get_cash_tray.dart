import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../Models/CashTray/cash_tray_model.dart';
import '../../Services/dio_service.dart';
import '../../const/urls.dart';


Future<List<CashTray>> getAllCashTrays(String search) async {
  final dio.Dio client = Get.find<DioService>().dio;

  try {
    final dio.Response response = await client.get(
      kCashTrayUrl,
      queryParameters: {
        'search': search,
        'isPaginated': '0',
        'onlyClosed': '1',
      },
    );

    final List list = response.data['data'] ?? [];

    return list.map((e) => CashTray.fromJson(e)).toList();
  } on dio.DioException catch (_) {
    return [];
  }
}




