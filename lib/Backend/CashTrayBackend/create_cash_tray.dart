import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../Services/dio_service.dart';
import '../../const/urls.dart';

Future getFieldsForCreateCashTray(String sessionId) async {
  final dio.Dio di = Get.find<DioService>().dio;

  try {
    final dio.Response response = await di.get(
      '$kCreateCashTrayUrl/$sessionId',
    );
    return response.data ?? {'success': false, 'message': 'Something went wrong'};
  } on dio.DioException catch (_) {
    return {'success': false, 'message': 'Something went wrong'};
  }
}


// Future getFieldsForCreateCashTray(String sessionId) async {
//   // print('object $sessionId');
//   final uri = Uri.parse('$kCreateCashTrayUrl/$sessionId');
//   String token = await getAccessTokenFromPref();
//   var response = await http.get(
//     uri,
//     headers: {
//       "Accept": "application/json",
//       "Authorization": "Bearer $token"
//     },
//   );
//
//   var p = json.decode(response.body);
//   // print('object $p');
//   if(p['success']==true) {
//     return p['data'];
//   }else {
//     return [];
//   }
// }

