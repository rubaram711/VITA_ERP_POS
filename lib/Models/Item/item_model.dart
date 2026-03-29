
import 'package:vita_pos/Models/Item/package_model.dart';
import 'package:vita_pos/Models/Item/subref_model.dart';

import '../Groups/groups_model.dart';
import '../category_model.dart';
import '../currency_model.dart';
import '../taxation_groups_model.dart';
import 'item_type_model.dart';

class ItemModel {
  int? id;
  int? companyId;
  String? mainCode;
  String? mainDescription;
  String? itemName;
  String? shortDescription;
  String? secondLanguageDescription;
  bool? canBeSold;
  bool? canBePurchased;
  bool? warranty;
  String? lastAllowedPurchaseDate;
  bool? blocked;
  bool? showOnPos;
  CategoryModel? category;
  ItemType? itemType;
  String? unitCost;
  String? unitPrice;
  num? quantity;
  String? weight;
  String? volume;
  bool? active;
  Currency? currency;
  Currency? priceCurrency;
  Currency? posCurrency;
  List<ItemImages>? itemImages;
  List<ItemCodes>? barcodes;
  List<ItemCodes>? supplierCodes;
  List<ItemCodes>? alternativeCodes;
  TaxationGroups? taxationGroup;
  List<Group>? itemGroups;
  PackageUnits? package;
  Package? defaultTransactionPackageType;
  SubRef? subRef;
  Map<String, num>? qtyOnHand;
  ItemModel(
      {this.id,
        this.companyId,
        this.mainCode,
        this.mainDescription,
        this.itemName,
        this.shortDescription,
        this.secondLanguageDescription,
        this.canBeSold,
        this.canBePurchased,
        this.warranty,
        this.lastAllowedPurchaseDate,
        this.blocked,
        this.showOnPos,
        this.category,
        this.itemType,
        this.unitCost,
        this.unitPrice,
        this.quantity,
        this.weight,
        this.volume,
        this.active,
        this.currency,
        this.priceCurrency,
        this.posCurrency,
        this.itemImages,
        this.barcodes,
        this.supplierCodes,
        this.alternativeCodes,
        this.taxationGroup,
        this.itemGroups,
        this.package,
        this.defaultTransactionPackageType,
        this.subRef,
        this.qtyOnHand,
      });

  ItemModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    mainCode = json['main_code'];
    mainDescription = json['main_description'];
    itemName = json['item_name'];
    shortDescription = json['short_description'];
    secondLanguageDescription = json['second_language_description'];
    canBeSold = json['can_be_sold'];
    canBePurchased = json['can_be_purchased'];
    warranty = json['warranty'];
    lastAllowedPurchaseDate = json['last_allowed_purchase_date'];
    blocked = json['blocked'];
    showOnPos = json['show_on_pos'];
    category = json['category'] != null
        ? CategoryModel.fromJson(json['category'])
        : null;
    itemType = json['item_type'] != null
        ? ItemType.fromJson(json['item_type'])
        : null;
    unitCost = json['unit_cost'];
    unitPrice = json['unit_price'];
    quantity = json['quantity'];
    weight = json['weight'];
    volume = json['volume'];
    active = json['active']==true || json['active']==1;
    currency = json['currency'] != null
        ? Currency.fromJson(json['currency'])
        : null;
    priceCurrency = json['price_currency'] != null
        ? Currency.fromJson(json['price_currency'])
        : null;
    posCurrency = json['pos_currency'] != null
        ? Currency.fromJson(json['pos_currency'])
        : null;
    if (json['item_images'] != null) {
      itemImages = <ItemImages>[];
      json['item_images'].forEach((v) {
        itemImages!.add(ItemImages.fromJson(v));
      });
    }
    if (json['barcodes'] != null) {
      barcodes = <ItemCodes>[];
      json['barcodes'].forEach((v) {
        barcodes!.add(ItemCodes.fromJson(v));
      });
    }
    if (json['supplier_codes'] != null) {
      supplierCodes = <ItemCodes>[];
      json['supplier_codes'].forEach((v) {
        supplierCodes!.add(ItemCodes.fromJson(v));
      });
    }
    if (json['alternative_codes'] != null) {
      alternativeCodes = <ItemCodes>[];
      json['alternative_codes'].forEach((v) {
        alternativeCodes!.add(ItemCodes.fromJson(v));
      });
    }
    taxationGroup = json['taxation_group'] != null
        ? TaxationGroups.fromJson(json['taxation_group'])
        : null;
    if (json['item_groups'] != null) {
      itemGroups = <Group>[];
      json['item_groups'].forEach((v) {
        itemGroups!.add(Group.fromJson(v));
      });
    }
    package =
    json['package'] != null ? PackageUnits.fromJson(json['package']) : null;
    defaultTransactionPackageType =
    json['default_transaction_package'] != null ? Package.fromJson(json['default_transaction_package']) : null;
    subRef =
    json['subrefObject'] != null ? SubRef.fromJson(json['subrefObject']) : null;
    if (json['qty_on_hand'] != null && json['qty_on_hand']  is Map ) {
      qtyOnHand = {};
      (json['qty_on_hand'] as Map<String, dynamic>).forEach((key, value) {
        qtyOnHand![key] = num.tryParse(value.toString()) ?? 0;
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    data['main_code'] = mainCode;
    data['main_description'] = mainDescription;
    data['item_name'] = itemName;
    data['short_description'] = shortDescription;
    data['second_language_description'] = secondLanguageDescription;
    data['can_be_sold'] = canBeSold;
    data['can_be_purchased'] = canBePurchased;
    data['warranty'] = warranty;
    data['last_allowed_purchase_date'] = lastAllowedPurchaseDate;
    data['blocked'] = blocked;
    data['show_on_pos'] = showOnPos;
    if (category != null) {
      data['category'] = category!.toJson();
    }
    if (itemType != null) {
      data['item_type'] = itemType!.toJson();
    }
    data['unit_cost'] = unitCost;
    data['unit_price'] = unitPrice;
    data['quantity'] = quantity;
    data['weight'] = weight;
    data['volume'] = volume;
    data['active'] = active;
    if (currency != null) {
      data['currency'] = currency!.toJson();
    }
    if (priceCurrency != null) {
      data['price_currency'] = priceCurrency!.toJson();
    }
    if (posCurrency != null) {
      data['pos_currency'] = posCurrency!.toJson();
    }
    if (itemImages != null) {
      data['item_images'] = itemImages!.map((v) => v.toJson()).toList();
    }
    if (barcodes != null) {
      data['barcodes'] = barcodes!.map((v) => v.toJson()).toList();
    }
    if (supplierCodes != null) {
      data['supplier_codes'] =
          supplierCodes!.map((v) => v.toJson()).toList();
    }
    if (alternativeCodes != null) {
      data['alternative_codes'] =
          alternativeCodes!.map((v) => v.toJson()).toList();
    }
    if (taxationGroup != null) {
      data['taxation_group'] = taxationGroup!.toJson();
    }
    if (itemGroups != null) {
      data['item_groups'] = itemGroups!.map((v) => v.toJson()).toList();
    }
    if (package != null) {
      data['package'] = package!.toJson();
    }
    if (defaultTransactionPackageType != null) {
      data['default_transaction_package'] = defaultTransactionPackageType!.toJson();
    }
    if (subRef != null) {
      data['subrefObject'] = subRef!.toJson();
    }
    if (qtyOnHand != null) {
      data['qty_on_hand'] = qtyOnHand;
    }

    return data;
  }
}




class PackageUnits {
  int? type;
  String? unitName;
  String? setName;
  String? setQuantity;
  String? supersetName;
  String? supersetQuantity;
  String? paletteName;
  String? paletteQuantity;
  String? containerName;
  String? containerQuantity;

  PackageUnits(
      {this.type,
        this.unitName,
        this.setName,
        this.setQuantity,
        this.supersetName,
        this.supersetQuantity,
        this.paletteName,
        this.paletteQuantity,
        this.containerName,
        this.containerQuantity,
      });

  PackageUnits.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    unitName = json['unit_name'];
    setName = json['set_name'];
    setQuantity = json['set_quantity'];
    supersetName = json['superset_name'];
    supersetQuantity = json['superset_quantity'];
    paletteName = json['palette_name'];
    paletteQuantity = json['palette_quantity'];
    containerName = json['container_name'];
    containerQuantity = json['container_quantity'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    data['unit_name'] = unitName;
    data['set_name'] = setName;
    data['set_quantity'] = setName;
    data['superset_name'] = supersetName;
    data['superset_quantity'] = supersetName;
    data['palette_name'] = paletteName;
    data['palette_quantity'] = paletteName;
    data['container_name'] = containerName;
    data['container_quantity'] = containerName;
    return data;
  }
}


class ItemImages {
  int? id;
  String? url;

  ItemImages({this.id, this.url});

  ItemImages.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['url'] = url;
    return data;
  }
}

class ItemCodes {
  int? id;
  String? code;
  int? printCode;
  int? companyId;
  int? itemId;
  String? createdAt;
  String? updatedAt;


  ItemCodes(
      {this.id,
        this.code,
        this.printCode,
        this.companyId,
        this.itemId,
        this.createdAt,
        this.updatedAt,
        });

  ItemCodes.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    printCode = json['print_code'];
    companyId = json['company_id'];
    itemId = json['item_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['id'] = id;
    data['code'] = code;
    data['print_code'] = printCode;
    data['company_id'] = companyId;
    data['item_id'] = itemId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}




extension ItemDropdownMapper on ItemModel {
  List<String> toDropdownRow() {
    return [
      mainCode ?? '',
      itemName ?? '',
      mainDescription ?? '',
      '${quantity ?? 0} Pcs',
    ];
  }

  List<String> get allCodes {
    return [
      ...?barcodes?.map((e) => e.code),
      ...?supplierCodes?.map((e) => e.code),
      ...?alternativeCodes?.map((e) => e.code),
    ].whereType<String>().toList();
  }
}
