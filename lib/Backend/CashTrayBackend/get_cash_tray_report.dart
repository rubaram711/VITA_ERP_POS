import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../Services/dio_service.dart';
import '../../const/urls.dart';

Future<Map> getCashTrayReport(String cashTrayId) async {
  final dio.Dio di = Get.find<DioService>().dio;

  try {
    final dio.Response response = await di.get(
      '$kReportCashTrayUrl/$cashTrayId',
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




