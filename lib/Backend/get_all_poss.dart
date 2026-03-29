import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:vita_pos/Models/POS/pos_terminal_model.dart';
import '../../Services/dio_service.dart';
import '../../const/urls.dart';

Future<List<PosTerminal>> getAllPos(String search) async {
  final dio.Dio client = Get.find<DioService>().dio;

  try {
    final dio.Response response = await client.get(
        kPosUrl,
        queryParameters: {
          'search': search,
          'isPaginated':'0'
        }
    );

    final List list = response.data['data'] ?? [];

    return list.map((e) => PosTerminal.fromJson(e)).toList();
  } on dio.DioException catch (_) {
    return [];
  }
}








