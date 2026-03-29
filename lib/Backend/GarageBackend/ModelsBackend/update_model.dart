import 'package:dio/dio.dart' as dio;
import '../../../Services/dio_service.dart';
import '../../../const/urls.dart';

Future<dynamic> editModel(
    String id,
    String name,
    int carBrandId
    ) async {
  final dio.Dio di = DioService().dio;

  final dio.FormData formData = dio.FormData.fromMap({
    "car_brand_id":carBrandId,
    "name":name,
  });

try{
  final dio.Response response = await di.post(
    '$kUpdateCarModelsUrl/$id',
    data: formData,
  );

  return response.data ?? {
    'success': false,
    'message': 'Something went wrong',
  };
}on dio.DioException catch (e) {
  if (e.response != null && e.response?.data != null) {
    return  {
      'success': false,
      'message': e.response!.data['message'],
    };
  }
  return {
    'success': false,
    'message': 'Network error',
  };
} catch (e) {
  return {
    'success': false,
    'message': 'Something went wrong',
  };
}
}




