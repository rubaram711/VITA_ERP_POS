class CarTechnician {
  int? id;
  int? companyId;
  String? name;
  String? createdAt;
  String? updatedAt;

  CarTechnician({this.id, this.companyId, this.name, this.createdAt, this.updatedAt});

  CarTechnician.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    name = json['name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    data['name'] = name;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}