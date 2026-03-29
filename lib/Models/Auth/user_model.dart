

import 'package:vita_pos/Models/RolesAndPermissions/roles.dart';
import 'company_model.dart';

class User {
  int? id;
  int? companyId;
  String? name;
  String? email;
  String? emailVerifiedAt;
  bool? isActive;
  String? createdAt;
  String? updatedAt;
  List<RoleModel>? roles;
  Company? company;
  bool? isSalesperson;

  User(
      {this.id,
        this.companyId,
        this.name,
        this.email,
        this.emailVerifiedAt,
        this.isActive,
        this.createdAt,
        this.updatedAt,
        this.roles,
        this.company,
        this.isSalesperson
      });

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    name = json['name'];
    email = json['email'];
    emailVerifiedAt = json['email_verified_at'];
    isActive = json['is_active']==true || json['is_active']==1 || json['active']==true;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['roles'] != null) {
      roles = <RoleModel>[];
      json['roles'].forEach((v) {
        roles!.add( RoleModel.fromJson(v));
      });
    }
    isSalesperson = json['is_salesperson'];
    company =
    json['company'] != null ?  Company.fromJson(json['company']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    data['name'] = name;
    data['email'] = email;
    data['email_verified_at'] = emailVerifiedAt;
    data['is_active'] = isActive;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (roles != null) {
      data['roles'] = roles!.map((v) => v.toJson()).toList();
    }
    if (company != null) {
      data['company'] = company!.toJson();
    }
    data['is_salesperson'] = isSalesperson;
    if (roles != null) {
      data['roles'] = roles!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}


