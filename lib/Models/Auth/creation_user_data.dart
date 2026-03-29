import '../RolesAndPermissions/roles.dart';
import '../cashing_methods_model.dart';

class CreationUserData {
  List<RoleModel>? roles;
  List<CashingMethods>? cashingMethods;
  List<CommissionMethods>? commissionMethods;

  CreationUserData({this.roles, this.cashingMethods, this.commissionMethods});

  CreationUserData.fromJson(Map<String, dynamic> json) {
    if (json['roles'] != null) {
      roles = <RoleModel>[];
      json['roles'].forEach((v) {
        roles!.add(RoleModel.fromJson(v));
      });
    }
    if (json['cashingMethods'] != null) {
      cashingMethods = <CashingMethods>[];
      json['cashingMethods'].forEach((v) {
        cashingMethods!.add(CashingMethods.fromJson(v));
      });
    }
    if (json['commissionMethods'] != null) {
      commissionMethods = <CommissionMethods>[];
      json['commissionMethods'].forEach((v) {
        commissionMethods!.add(CommissionMethods.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (roles != null) {
      data['roles'] = roles!.map((v) => v.toJson()).toList();
    }
    if (cashingMethods != null) {
      data['cashingMethods'] =
          cashingMethods!.map((v) => v.toJson()).toList();
    }
    if (commissionMethods != null) {
      data['commissionMethods'] =
          commissionMethods!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}




class CommissionMethods {
  int? id;
  String? title;

  CommissionMethods({this.id, this.title});

  CommissionMethods.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    return data;
  }
}