
import 'Auth/company_model.dart';

class TaxationGroups {
  int? id;
  int? companyId;
  Company? company;
  String? code;
  String? name;
  bool? active;
  List<TaxRates>? taxRates;
  String? createdAt;
  String? updatedAt;

  TaxationGroups(
      {this.id,
        this.companyId,
        this.company,
        this.code,
        this.name,
        this.active,
        this.taxRates,
        this.createdAt,
        this.updatedAt});

  TaxationGroups.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    company =
    json['company'] != null ?  Company.fromJson(json['company']) : null;
    code = json['code'];
    name = json['name'];
    active = json['active']==true|| json['active']==1;
    if (json['tax_rates'] != null) {
      taxRates = <TaxRates>[];
      json['tax_rates'].forEach((v) {
        taxRates!.add(TaxRates.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    if (company != null) {
      data['company'] = company!.toJson();
    }
    data['code'] = code;
    data['name'] = name;
    data['active'] = active;
    if (taxRates != null) {
      data['tax_rates'] = taxRates!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}



class TaxRates {
  int? id;
  int? taxationGroupId;
  String? startDate;
  String? taxRate;
  String? createdAt;
  String? updatedAt;

  TaxRates(
      {this.id,
        this.taxationGroupId,
        this.startDate,
        this.taxRate,
        this.createdAt,
        this.updatedAt});

  TaxRates.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    taxationGroupId = json['taxation_group_id'];
    startDate = json['start_date'];
    taxRate = json['tax_rate'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['id'] = id;
    data['taxation_group_id'] = taxationGroupId;
    data['start_date'] = startDate;
    data['tax_rate'] = taxRate;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}