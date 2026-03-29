class PricelistModel {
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

  PricelistModel(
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
        this.updatedAt});

  PricelistModel.fromJson(Map<String, dynamic> json) {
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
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
    return data;
  }
}



enum RuleApplyOn {
  global,
  category,
  item,
}

enum ComputationMethod {
  percentage,
  fixedAmount,
  fixedPrice,
}

enum BaseSource {
  basePrice,
  parentList,
}

extension RuleApplyOnX on RuleApplyOn {
  String get value {
    switch (this) {
      case RuleApplyOn.global:
        return 'global';
      case RuleApplyOn.category:
        return 'category';
      case RuleApplyOn.item:
        return 'item';
    }
  }
}

extension ComputationMethodX on ComputationMethod {
  String get value {
    switch (this) {
      case ComputationMethod.percentage:
        return 'percentage';
      case ComputationMethod.fixedAmount:
        return 'fixed_amount';
      case ComputationMethod.fixedPrice:
        return 'fixed_price';
    }
  }
}

extension BaseSourceX on BaseSource {
  String get value {
    switch (this) {
      case BaseSource.basePrice:
        return 'base_price';
      case BaseSource.parentList:
        return 'parent_list';
    }
  }
}



class PriceRule {
  final RuleApplyOn applyOn;
  final int? categoryId;
  final int? itemId;

  final ComputationMethod computationMethod;
  final double value;
  final BaseSource baseSource;

  final int? parentId;

  PriceRule({
    required this.applyOn,
    this.categoryId,
    this.itemId,
    required this.computationMethod,
    required this.value,
    required this.baseSource,
    this.parentId,
  });

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> map = {
      'apply_on': applyOn.value,
      'computation_method': computationMethod.value,
      'value': value,
      'base_source': baseSource.value,
    };

    if (applyOn == RuleApplyOn.category && categoryId != null) {
      map['category_id'] = categoryId;
    }

    if (applyOn == RuleApplyOn.item && itemId != null) {
      map['item_id'] = itemId;
    }

    return map;
  }


  Map<String, dynamic> toMapWithoutParent() {
    return toMap();
  }
}

class CreatePriceListRequest {
  final String name;
  final String currencyId;
  final List<PriceRule> rules;
  final int? parentId; // <-- نضيفه هنا كحقل مستقل

  CreatePriceListRequest({
    required this.name,
    required this.currencyId,
    required this.rules,
    this.parentId,
  });

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> map = {
      'name': name,
      'currency_id': currencyId,
      'rules': rules.map((e) => e.toMapWithoutParent()).toList(),
    };

    if (parentId != null) {
      map['parent_id'] = parentId; // <-- يبعث منفصل
    }

    return map;
  }
}



class RuleDraft {
  RuleApplyOn? applyOn;

  int? categoryId;
  int? itemId;
  int? parentId;

  ComputationMethod? computationMethod;
  double? value;
  BaseSource? baseSource;

  bool get isValid {
    if (applyOn == null) return false;
    if (computationMethod == null) return false;
    if (value == null) return false;
    if (baseSource == null) return false;

    if (applyOn == RuleApplyOn.category && categoryId == null) {
      return false;
    }

    if (applyOn == RuleApplyOn.item && itemId == null) {
      return false;
    }

    if (baseSource == BaseSource.parentList && parentId == null) {
      return false;
    }

    return true;
  }

  PriceRule toPriceRule() {
    if (!isValid) {
      throw Exception('Invalid rule draft');
    }

    return PriceRule(
      applyOn: applyOn!,
      categoryId: categoryId,
      itemId: itemId,
      parentId: parentId,
      computationMethod: computationMethod!,
      value: value!,
      baseSource: baseSource!,
    );
  }

  void reset() {
    applyOn = null;
    categoryId = null;
    itemId = null;
    parentId = null;
    computationMethod = null;
    value = null;
    baseSource = null;
  }
}