// class Roles {
//   int? id;
//   int? companyId;
//   String? name;
//   String? guardName;
//   String? createdAt;
//   String? updatedAt;
//   PivotForRole? pivot;
//
//   Roles(
//       {this.id,
//         this.companyId,
//         this.name,
//         this.guardName,
//         this.createdAt,
//         this.updatedAt,
//         this.pivot});
//
//   Roles.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     companyId = json['company_id'];
//     name = json['name'];
//     guardName = json['guard_name'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     pivot = json['pivot'] != null ? new PivotForRole.fromJson(json['pivot']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['company_id'] = companyId;
//     data['name'] = name;
//     data['guard_name'] = guardName;
//     data['created_at'] = createdAt;
//     data['updated_at'] = updatedAt;
//     if (pivot != null) {
//       data['pivot'] = pivot!.toJson();
//     }
//     return data;
//   }
// }
//
// class PivotForRole {
//   int? modelId;
//   int? roleId;
//
//   PivotForRole({this.modelId, this.roleId});
//
//   PivotForRole.fromJson(Map<String, dynamic> json) {
//     modelId = json['model_id'];
//     roleId = json['role_id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['model_id'] = modelId;
//     data['role_id'] = roleId;
//     return data;
//   }
// }
