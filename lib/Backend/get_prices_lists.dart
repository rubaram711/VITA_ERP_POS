import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../Models/PriceListModel/pricelist_model.dart';
import '../../Services/dio_service.dart';
import '../../const/urls.dart';

Future<List<PricelistModel>> getPricesLists() async {
  final dio.Dio client = Get.find<DioService>().dio;

  try {
    final dio.Response response = await client.get(
      kPriceListUrl,
    );

    final List list = response.data['data'] ?? [];

    return list.map((e) => PricelistModel.fromJson(e)).toList();
  } on dio.DioException catch (_) {
    return [];
  }
}






