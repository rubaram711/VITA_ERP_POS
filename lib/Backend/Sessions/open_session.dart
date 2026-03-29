import 'package:dio/dio.dart' as dio;
import 'package:get_storage/get_storage.dart';
import '../../../const/urls.dart';
import '../../../Services/dio_service.dart';


Future openSession(String note) async {
  final dio.Dio di = DioService().dio;
  final box = GetStorage();
  String posTerminalId= box.read('selected_pos_id');
  dio.FormData formData = dio.FormData.fromMap({
    'pos_terminal_id':posTerminalId,
    'note':note
  });
  final dio.Response response = await di.post(
    kSessionsUrl,
    data: formData,
  );
  return response.data;
}



