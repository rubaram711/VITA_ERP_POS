import 'package:vita_pos/Models/RolesAndPermissions/permissions.dart';

class RoleModel {
  int? id;
  int? companyId;
  String? name;
  String? guardName;
  String? createdAt;
  String? updatedAt;
  List<PermissionModel>? permissions;

  RoleModel(
      {this.id,
        this.companyId,
        this.name,
        this.guardName,
        this.createdAt,
        this.updatedAt,
        this.permissions});

  RoleModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    name = json['name'];
    guardName = json['guard_name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['permissions'] != null) {
      permissions = <PermissionModel>[];
      json['permissions'].forEach((v) {
        permissions!.add(PermissionModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    data['name'] = name;
    data['guard_name'] = guardName;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (permissions != null) {
      data['permissions'] = permissions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}