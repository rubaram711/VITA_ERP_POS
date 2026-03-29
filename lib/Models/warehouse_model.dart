import 'Auth/company_model.dart';
import 'Item/item_model.dart';

class Warehouse {
  int? id;
  Company? company;
  String? warehouseNumber;
  String? name;
  String? type;
  String? address;
  int? blocked;
  int? active;
  List<ItemModel>? items;

  Warehouse(
      {this.id,
        this.company,
        this.warehouseNumber,
        this.name,
        this.type,
        this.address,
        this.blocked,
        this.active,
        this.items});

  Warehouse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    company =
    json['company'] != null ? Company.fromJson(json['company']) : null;
    warehouseNumber = json['warehouse_number'];
    name = json['name'];
    type = json['type'];
    address = json['address'];
    blocked = json['blocked'];
    active = json['active'];
    if (json['items'] != null) {
      items = <ItemModel>[];
      json['items'].forEach((v) {
        items!.add(ItemModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    if (company != null) {
      data['company'] = company!.toJson();
    }
    data['warehouse_number'] = warehouseNumber;
    data['name'] = name;
    data['type'] = type;
    data['address'] = address;
    data['blocked'] = blocked;
    data['active'] = active;
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    return data;
  }


}


extension WarehouseForm on Warehouse {
  Map<String, dynamic> toCreatePayload() {
    return {
      'name': name,
      'address': address,
      'active': active,
      'blocked': blocked,
    };
  }

  Map<String, dynamic> toUpdatePayload() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'active': active,
      'blocked': blocked,
    };
  }
}
