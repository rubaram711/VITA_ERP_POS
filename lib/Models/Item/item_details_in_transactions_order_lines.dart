
import '../Groups/groups_model.dart';

class ItemDetails {
  int? id;
  String? itemName;
  String? mainCode;
  String? mainDescription;
  String? mainImageUrl;
  List<Group>? itemGroups;

  ItemDetails(
      {this.id,
        this.itemName,
        this.mainCode,
        this.mainDescription,
        this.mainImageUrl,
      this.itemGroups
      });

  ItemDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    itemName = json['item_name'];
    mainCode = json['main_code'];
    mainDescription = json['main_description'];
    mainImageUrl = json['main_image_url'];
    if (json['item_groups'] != null) {
      itemGroups = <Group>[];
      json['item_groups'].forEach((v) {
        itemGroups!.add(Group.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['id'] = id;
    data['item_name'] = itemName;
    data['main_code'] = mainCode;
    data['main_description'] = mainDescription;
    data['main_image_url'] = mainImageUrl;
    if (itemGroups != null) {
      data['item_groups'] = itemGroups!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
