import 'package:dio/dio.dart' as dio;
import '../../../Services/dio_service.dart';
import '../../../const/urls.dart';

Future<dynamic> editBrand(
    String id,
    String name,
    ) async {
  final dio.Dio di = DioService().dio;

  final dio.FormData formData = dio.FormData.fromMap({
    "name":name,
  });


  final dio.Response response = await di.post(
    '$kUpdateCarBrandsUrl/$id',
    data: formData,
  );

  return response.data ?? [];
}



