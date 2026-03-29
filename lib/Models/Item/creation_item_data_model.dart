import 'package:vita_pos/Models/Item/package_model.dart';
import 'package:vita_pos/Models/Item/subref_model.dart';

import '../Groups/groups_model.dart';
import '../category_model.dart';
import '../currency_model.dart';
import '../taxation_groups_model.dart';
import 'item_type_model.dart';


class ItemCreationData {
  List<CategoryModel> categories;
  List<ItemType> itemTypes;
  List<TaxationGroups> taxationGroups;
  List<Currency> currencies;
  List<Group> itemGroups;
  List<Package> packages;
  List<SubRef> subrefs;
  String mainCode;

  ItemCreationData({
    required this.categories,
    required this.itemTypes,
    required this.taxationGroups,
    required this.currencies,
    required this.itemGroups,
    required this.packages,
    required this.subrefs,
    required this.mainCode,
  });

  factory ItemCreationData.fromJson(Map<String, dynamic> json) {
    return ItemCreationData(
      categories: (json['categories'] as List)
          .map((e) => CategoryModel.fromJson(e))
          .toList(),

      itemTypes: (json['itemTypes'] as List)
          .map((e) => ItemType.fromJson(e))
          .toList(),

      taxationGroups: (json['taxationGroups'] as List)
          .map((e) => TaxationGroups.fromJson(e))
          .toList(),

      currencies: (json['currencies'] as List)
          .map((e) => Currency.fromJson(e))
          .toList(),

      itemGroups: (json['itemGroups'] as List)
          .map((e) => Group.fromJson(e))
          .toList(),

      packages: (json['packages'] as List)
          .map((e) => Package.fromJson(e))
          .toList(),

      subrefs: (json['subrefs'] as List)
          .map((e) => SubRef.fromJson(e))
          .toList(),

      mainCode: json['mainCode'],
    );
  }
}


