import 'package:vita_pos/Models/PriceListModel/price_list_in_transactions.dart';

import '../Client/client_model.dart';
import '../Item/item_model.dart';
import '../category_model.dart';
import '../currency_model.dart';

class PricelistDetailsModel {
  int? id;
  int? companyId;
  int? clientId;
  String? name;
  int? parentId;
  int? isDynamic;
  Currency? currency;
  int? priority;
  int? active;
  String? createdAt;
  String? updatedAt;
  List<ItemModel>? items;
  List<Rules>? rules;
  PriceListModel? parent;
  ClientModel? client;

  PricelistDetailsModel(
      {this.id,
        this.companyId,
        this.clientId,
        this.name,
        this.parentId,
        this.isDynamic,
        this.currency,
        this.priority,
        this.active,
        this.createdAt,
        this.updatedAt,
        this.items,
        this.rules,
        this.parent,
        this.client});

  PricelistDetailsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    clientId = json['client_id'];
    name = json['name'];
    parentId = json['parent_id'];
    isDynamic = json['is_dynamic'];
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
    if (json['rules'] != null) {
      rules = <Rules>[];
      json['rules'].forEach((v) {
        rules!.add(Rules.fromJson(v));
      });
    }
    parent =
    json['parent'] != null ? PriceListModel.fromJson(json['parent']) : null;
    currency=json['currency'] != null ? Currency.fromJson(json['currency']) : null;
    client = json['client'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    data['client_id'] = clientId;
    data['name'] = name;
    data['parent_id'] = parentId;
    data['is_dynamic'] = isDynamic;
    data['priority'] = priority;
    data['active'] = active;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (currency != null) {
      data['currency'] = currency!.toJson();
    }
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    if (rules != null) {
      data['rules'] = rules!.map((v) => v.toJson()).toList();
    }
    if (parent != null) {
      data['parent'] = parent!.toJson();
    }
    data['client'] = client;
    return data;
  }
}

class Rules {
  int? id;
  int? priceListId;
  String? applyOn;
  CategoryModel? category;
  ItemModel? item;
  String? baseSource;
  String? computationMethod;
  String? value;
  String? startDate;
  int? endDate;
  int? priority;
  String? createdAt;
  String? updatedAt;

  Rules(
      {this.id,
        this.priceListId,
        this.applyOn,
        this.category,
        this.item,
        this.baseSource,
        this.computationMethod,
        this.value,
        this.startDate,
        this.endDate,
        this.priority,
        this.createdAt,
        this.updatedAt});

  Rules.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    priceListId = json['price_list_id'];
    applyOn = json['apply_on'];
    if(json['category']!=null) {
      category = CategoryModel.fromJson(json['category']);
    }
    if(json['item']!=null) {
      item = ItemModel.fromJson(json['item']);
    }
    baseSource = json['base_source'];
    computationMethod = json['computation_method'];
    value = json['value'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    priority = json['priority'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['price_list_id'] = priceListId;
    data['apply_on'] = applyOn;
    data['category_id'] = category!.toJson();
    data['item_id'] = item!.toJson();
    data['base_source'] = baseSource;
    data['computation_method'] = computationMethod;
    data['value'] = value;
    data['start_date'] = startDate;
    data['end_date'] = endDate;
    data['priority'] = priority;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

