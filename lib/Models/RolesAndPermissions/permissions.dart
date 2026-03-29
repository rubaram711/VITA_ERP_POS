class PermissionModel {
  int? id;
  String? name;
  String? guardName;
  String? createdAt;
  String? updatedAt;

  PermissionModel(
      {this.id, this.name, this.guardName, this.createdAt, this.updatedAt});

  PermissionModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    guardName = json['guard_name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['guard_name'] = guardName;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
