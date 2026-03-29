class Cars {
  int? id;
  int? clientId;
  int? carBrandId;
  int? carModelId;
  int? carColorId;
  int? carTechnicianId;
  String? plateNumber;
  String? chassisNumber;
  String? carFax;
  String? year;
  String? rating;
  int? odometer;
  String? comment;
  String? createdAt;
  String? updatedAt;
  String? brandName;
  String? modelName;
  String? techName;
  String? colorName;

  Cars(
      {this.id,
        this.clientId,
        this.carBrandId,
        this.carModelId,
        this.carColorId,
        this.carTechnicianId,
        this.plateNumber,
        this.chassisNumber,
        this.carFax,
        this.year,
        this.rating,
        this.odometer,
        this.comment,
        this.createdAt,
        this.updatedAt,
        this.brandName,
        this.modelName,
        this.techName,
        this.colorName});

  Cars.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    clientId = json['client_id'];
    carBrandId = json['car_brand_id'];
    carModelId = json['car_model_id'];
    carColorId = json['car_color_id'];
    carTechnicianId = json['car_technician_id'];
    plateNumber = json['plate_number'];
    chassisNumber = json['chassis_number'];
    carFax = json['car_fax'];
    year = json['year'];
    rating = json['rating'];
    odometer = json['odometer'];
    comment = json['comment'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    brandName = json['brand_name'];
    modelName = json['model_name'];
    techName = json['tech_name'];
    colorName = json['color_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['client_id'] = clientId;
    data['car_brand_id'] = carBrandId;
    data['car_model_id'] = carModelId;
    data['car_color_id'] = carColorId;
    data['car_technician_id'] = carTechnicianId;
    data['plate_number'] = plateNumber;
    data['chassis_number'] = chassisNumber;
    data['car_fax'] = carFax;
    data['year'] = year;
    data['rating'] = rating;
    data['odometer'] = odometer;
    data['comment'] = comment;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['brand_name'] = brandName;
    data['model_name'] = modelName;
    data['tech_name'] = techName;
    data['color_name'] = colorName;
    return data;
  }
}