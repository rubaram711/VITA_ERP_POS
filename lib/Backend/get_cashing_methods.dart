import 'package:dio/dio.dart' as dio;
import '../../../Models/cashing_methods_model.dart';
import '../../../Services/dio_service.dart';
import '../../../const/urls.dart';

Future<List<CashingMethods>> getCashingMethods(String search) async {
  final dio.Dio di = DioService().dio;

  final dio.Response response = await di.get(
    kCashingMethodUrl,
    queryParameters: {
      'search': search,
      'isPaginated': '0',
    },
  );

  final List list = response.data['data'] ?? [];

  return list.map((e) => CashingMethods.fromJson(e)).toList();
}

