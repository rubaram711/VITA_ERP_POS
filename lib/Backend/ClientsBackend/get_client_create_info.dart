import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../Services/dio_service.dart';
import '../../const/urls.dart';

Future getFieldsForCreateClient() async {
  final dio.Dio di = Get.find<DioService>().dio;

  try {
    final dio.Response response = await di.get(
      kGetFieldsForCreateClientUrl,
    );
    return response.data ?? {'success': false, 'message': 'Something went wrong'};
  } on dio.DioException catch (_) {
    return {'success': false, 'message': 'Something went wrong'};
  }
}
