import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import '../../../Services/dio_service.dart';
import '../../../const/urls.dart';

Future<List<dynamic>> getAllBrands(
    String search) async {
  final dio.Dio di = Get.find<DioService>().dio;

  final Map<String, dynamic> params =
{
    'search': search,
    'isPaginated': '0'
  };

  try {
    final dio.Response response = await di.get(
      kCarBrandsTermsUrl,
      queryParameters: params,
    );

    if (response.data != null && response.data['data'] is List) {
      return response.data['data'];
    }

    return [];
  } on dio.DioException catch (_) {
    return [];
  }
}

