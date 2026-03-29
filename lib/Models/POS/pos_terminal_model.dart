import '../Auth/company_model.dart';
import '../Sessions/sessions_model.dart';
import '../warehouse_model.dart';

class PosTerminal {
  int? id;
  int? companyId;
  int? warehouseId;
  String? name;
  String? address;
  String? posNumber;
  bool? isActive;
  String? createdAt;
  String? updatedAt;
  Warehouse? warehouse;
  List<Session>? sessions;
  Company? company;

  PosTerminal(
      {this.id,
        this.companyId,
        this.warehouseId,
        this.name,
        this.address,
        this.posNumber,
        this.isActive,
        this.createdAt,
        this.updatedAt,
        this.warehouse,
        this.sessions,
        this.company});

  PosTerminal.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    warehouseId = json['warehouse_id'];
    name = json['name'];
    address = json['address'];
    posNumber = json['pos_number'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    warehouse = json['warehouse'] != null
        ?  Warehouse.fromJson(json['warehouse'])
        : null;
    if (json['sessions'] != null) {
      sessions = <Session>[];
      json['sessions'].forEach((v) {
        sessions!.add(Session.fromJson(v));
      });
    }
    company =
    json['company'] != null ? Company.fromJson(json['company']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    data['warehouse_id'] = warehouseId;
    data['name'] = name;
    data['address'] = address;
    data['pos_number'] = posNumber;
    data['is_active'] = isActive;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (warehouse != null) {
      data['warehouse'] = warehouse!.toJson();
    }
    if (sessions != null) {
      data['sessions'] = sessions!.map((v) => v.toJson()).toList();
    }
    if (company != null) {
      data['company'] = company!.toJson();
    }
    return data;
  }
}

