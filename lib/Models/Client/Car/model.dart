import 'brand.dart';

class CarModels {
  int? id;
  int? carBrandId;
  int? userId;
  String? name;
  String? createdAt;
  String? updatedAt;
  CarBrand? brand;

  CarModels(
      {this.id,
        this.carBrandId,
        this.userId,
        this.name,
        this.createdAt,
        this.updatedAt,
        this.brand});

  CarModels.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    carBrandId = json['car_brand_id'];
    userId = json['user_id'];
    name = json['name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    brand = json['brand'] != null ? CarBrand.fromJson(json['brand']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['car_brand_id'] = carBrandId;
    data['user_id'] = userId;
    data['name'] = name;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (brand != null) {
      data['brand'] = brand!.toJson();
    }
    return data;
  }
}

