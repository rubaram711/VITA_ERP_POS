class CashingMethods {
  int? id;
  int? companyId;
  String? title;
  int? active;
  String? image;
  String? createdAt;
  String? updatedAt;


  CashingMethods(
      {this.id,
        this.companyId,
        this.title,
        this.active,
        this.image,
        this.createdAt,
        this.updatedAt,
      });

  CashingMethods.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    title = json['title'];
    active = json['active'];
    image = json['image'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    data['title'] = title;
    data['active'] = active;
    data['image'] = image;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}