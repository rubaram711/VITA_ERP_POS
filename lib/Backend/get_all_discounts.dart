import 'package:dio/dio.dart' as dio;
import '../../../Models/discount_model.dart';
import '../../../Services/dio_service.dart';
import '../../../const/urls.dart';

Future<List<DiscountModel>> getAllDiscounts() async {
  final dio.Dio di = DioService().dio;

  final dio.Response response = await di.get(
    kDiscountsUrl,
    queryParameters: {
      'isPaginated': '0',
    },
  );

  final List list = response.data['data'] ?? [];

  return list.map((e) => DiscountModel.fromJson(e)).toList();
}



