class CategoryModel {
  int? id;
  int? companyId;
  String? categoryName;
  int? iLft;
  int? iRgt;
  int? parentId;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? showName;
  String? rootName;
  List<CategoryModel>? children;

  CategoryModel(
      {this.id,
        this.companyId,
        this.categoryName,
        this.iLft,
        this.iRgt,
        this.parentId,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
        this.showName,
        this.rootName,
        this.children});

  CategoryModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    categoryName = json['category_name']??json['name'];
    iLft = json['_lft'];
    iRgt = json['_rgt'];
    parentId = json['parent_id'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    showName = json['show_name'];
    rootName = json['root_name'];
    if (json['children'] != null) {
      children = <CategoryModel>[];
      json['children'].forEach((v) {
        children!.add(CategoryModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    data['category_name'] = categoryName;
    data['_lft'] = iLft;
    data['_rgt'] = iRgt;
    data['parent_id'] = parentId;
    data['deleted_at'] = deletedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['show_name'] = showName;
    data['root_name'] = rootName;
    if (children != null) {
      data['children'] = children!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}



