import 'package:dio/dio.dart';
import '../const/urls.dart';

Future login(String email, String password) async {
  final dio = Dio();
  try {
    final response = await dio.post(
      kLoginUrl,
      data: {'email': email, 'password': password},
    );
    return response.data;
  } on DioException catch (e) {
    return e.response?.data ??
        {'success': false, 'message': 'Something went wrong'};
  }
}
