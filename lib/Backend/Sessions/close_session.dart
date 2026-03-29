import 'package:dio/dio.dart' as dio;
import '../../../const/urls.dart';
import '../../../Services/dio_service.dart';


Future closeSession(String id,String note) async {
  final dio.Dio di = DioService().dio;
  dio.FormData formData = dio.FormData.fromMap({
    'note':note
  });
  final dio.Response response = await di.post(
    '$kCloseSessionsUrl/$id',
    data: formData,
  );
  return response.data;
}

