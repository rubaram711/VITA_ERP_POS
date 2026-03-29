class DiscountModel {
  int? id;
  int? companyId;
  String? type;
  String? value;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  DiscountModel(
      {this.id,
        this.companyId,
        this.type,
        this.value,
        this.createdAt,
        this.updatedAt,
        this.deletedAt});

  DiscountModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    type = json['type'];
    value = json['value'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    data['type'] = type;
    data['value'] = value;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }
}
