import 'model.dart';

class CarBrand {
  int? id;
  int? userId;
  String? name;
  String? createdAt;
  String? updatedAt;
  List<CarModels>? carModels;

  CarBrand(
      {this.id,
        this.userId,
        this.name,
        this.createdAt,
        this.updatedAt,
        this.carModels});

  CarBrand.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    name = json['name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['car_models'] != null) {
      carModels = <CarModels>[];
      json['car_models'].forEach((v) {
        carModels!.add(CarModels.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['name'] = name;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (carModels != null) {
      data['car_models'] = carModels!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
