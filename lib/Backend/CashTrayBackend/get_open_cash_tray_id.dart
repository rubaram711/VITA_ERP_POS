import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../Services/dio_service.dart';
import '../../const/urls.dart';

Future<Map> getOpenCashTrayId(String sessionId) async {
  final dio.Dio client = Get.find<DioService>().dio;

  try {
    final dio.Response response = await client.get(
      '$kGetCurrentCashTrayUrl/$sessionId',
    );

    return response.data['data'] ?? {};
  } on dio.DioException catch (_) {
    return {};
  }
}



// Future getOpenCashTrayId(String sessionId,String userId) async {
//   final uri = Uri.parse(kGetCurrentCashTrayUrl);
//   String token = await getAccessTokenFromPref();
//   var response = await http.post(
//     uri,
//     headers: {
//       "Accept": "application/json",
//       "Authorization": "Bearer $token"
//     },
//     body: {
//       'sessionId':sessionId,
//       'userId':userId
//     }
//   );
//
//   var p = json.decode(response.body);
//   // print('cashTray $p');
//   if(p['success']==true && '${p['data']??[]}'!='[]') {
//     return p['data'];
//   }else{
//     return [];
//   }
// }

