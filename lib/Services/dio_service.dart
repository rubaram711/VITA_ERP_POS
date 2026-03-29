import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:vita_pos/const/urls.dart';

import '../Controllers/auth_controller.dart';
class DioService {
  late final Dio dio;

  DioService() {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Accept': 'application/json',
        },
      ),
    );

    _addInterceptors();
  }

  void _addInterceptors() {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = Get.find<AuthController>().token.value;
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (error, handler) {
          if (error.response?.statusCode == 401) {
            Get.find<AuthController>().logout();
          }
          handler.next(error);
        },
      ),
    );
  }
}

// class DioService {
//   late final Dio dio;
//
//   DioService() {
//     dio = Dio(
//       BaseOptions(
//         baseUrl: baseUrl,
//         connectTimeout: const Duration(seconds: 30),
//         receiveTimeout: const Duration(seconds: 30),
//       ),
//     );
//
//     _addInterceptors();
//   }
//
//   void _addInterceptors() {
//     dio.interceptors.add(
//       InterceptorsWrapper(
//         onRequest: (options, handler) {
//           final token = Get.find<AuthController>().token.value;
//           if (token != null) {
//             options.headers['Authorization'] = 'Bearer $token';
//           }
//           handler.next(options);
//         },
//         onError: (error, handler) {
//           // optional: handle 401 globally
//           if (error.response?.statusCode == 401) {
//             Get.find<AuthController>().logout();
//           }
//           handler.next(error);
//         },
//       ),
//     );
//   }
// }
//final dio = Get.find<DioService>().dio;
//
// final response = await dio.get('/users');