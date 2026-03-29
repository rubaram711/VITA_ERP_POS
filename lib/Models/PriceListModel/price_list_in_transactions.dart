
import '../Item/item_model.dart';

class PriceListModel {
  int? id;
  int? companyId;
  int? clientId;
  String? name;
  int? parentId;
  int? isDynamic;
  int? currencyId;
  int? priority;
  int? active;
  String? createdAt;
  String? updatedAt;
  List<ItemModel>? items;

  PriceListModel(
      {this.id,
        this.companyId,
        this.clientId,
        this.name,
        this.parentId,
        this.isDynamic,
        this.currencyId,
        this.priority,
        this.active,
        this.createdAt,
        this.updatedAt,
        this.items});

  PriceListModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    clientId = json['client_id'];
    name = json['name'];
    parentId = json['parent_id'];
    isDynamic = json['is_dynamic'];
    currencyId = json['currency_id'];
    priority = json['priority'];
    active = json['active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['items'] != null) {
      items = <ItemModel>[];
      json['items'].forEach((v) {
        items!.add( ItemModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    data['client_id'] = clientId;
    data['name'] = name;
    data['parent_id'] = parentId;
    data['is_dynamic'] = isDynamic;
    data['currency_id'] = currencyId;
    data['priority'] = priority;
    data['active'] = active;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}