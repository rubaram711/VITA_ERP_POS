import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../Services/dio_service.dart';
import '../../const/urls.dart';

Future<Map> getOpenSessionId() async {
  final box = GetStorage();
  String posTerminalId= box.read('selected_pos_id');
  final dio.Dio di = Get.find<DioService>().dio;

  try {
    final dio.Response response = await di.get(
      '$kGetOpenSessionIdUrl/$posTerminalId',
    );

    return response.data;
  } on dio.DioException catch (e) {
    return e.response?.data ??
        {
          'success': false,
          'message': 'Something went wrong',
        };
  }
}




