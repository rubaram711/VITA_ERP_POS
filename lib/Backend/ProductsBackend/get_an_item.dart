import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

import '../../Services/dio_service.dart';
import '../../const/urls.dart';

Future<Map<String, dynamic>> getAnItem(String itemId) async {
  final dio.Dio di = Get.find<DioService>().dio;

  try {
    final dio.Response response = await di.get(
      '$kGetAllProductsUrl/$itemId',
    );

    return response.data ?? {
      'success': false,
      'message': 'Something went wrong',
    };
  } on dio.DioException catch (_) {
    return {
      'success': false,
      'message': 'Something went wrong',
    };
  }
}







//https://theravenstyle.com/api/items/{itemId}/with-warehouse/{warehouseId}
// Future getAnItem(String itemId,String warehouseId) async {
//   final uri = Uri.parse('$kGetAllProductsUrl/$itemId')
//       .replace(queryParameters: {
//     'itemId': itemId,
//     'warehouseId':warehouseId,
//   })
//   ;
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
//   // print('one f $p');
//   return p;
// }




