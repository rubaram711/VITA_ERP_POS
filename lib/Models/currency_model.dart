class Currency {
  int? id;
  String? code;
  String? name;
  String? symbol;
  bool? active;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  List<CurrencyRates>? outgoingRates;
  List<CurrencyRates>? incomingRates;

  Currency(
      {this.id,
        this.code,
        this.name,
        this.symbol,
        this.active,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.outgoingRates,
        this.incomingRates});

  Currency.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    name = json['name'];
    symbol = json['symbol'];
    active = json['active']==true || json['active']==1;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    if (json['outgoing_rates'] != null) {
      outgoingRates = <CurrencyRates>[];
      json['outgoing_rates'].forEach((v) {
        outgoingRates!.add(CurrencyRates.fromJson(v));
      });
    }
    if (json['incoming_rates'] != null) {
      incomingRates = <CurrencyRates>[];
      json['incoming_rates'].forEach((v) {
        incomingRates!.add(  CurrencyRates.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['code'] = code;
    data['name'] = name;
    data['symbol'] = symbol;
    data['active'] = active;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    if (outgoingRates != null) {
      data['outgoing_rates'] =
          outgoingRates!.map((v) => v.toJson()).toList();
    }
    if (incomingRates != null) {
      data['incoming_rates'] =
          incomingRates!.map((v) => v.toJson()).toList();
    }
    return data;
  }


  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Currency &&
              runtimeType == other.runtimeType &&
              code == other.code;

  @override
  int get hashCode => code.hashCode;

}

class CurrencyRates {
  int? id;
  int? companyId;
  int? fromCurrencyId;
  int? toCurrencyId;
  String? rate;
  String? sourceType;
  int? updatedByUserId;
  String? createdAt;
  String? updatedAt;

  CurrencyRates(
      {this.id,
        this.companyId,
        this.fromCurrencyId,
        this.toCurrencyId,
        this.rate,
        this.sourceType,
        this.updatedByUserId,
        this.createdAt,
        this.updatedAt});

  CurrencyRates.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    fromCurrencyId = json['from_currency_id'];
    toCurrencyId = json['to_currency_id'];
    rate = json['rate'];
    sourceType = json['source_type'];
    updatedByUserId = json['updated_by_user_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    data['from_currency_id'] = fromCurrencyId;
    data['to_currency_id'] = toCurrencyId;
    data['rate'] = rate;
    data['source_type'] = sourceType;
    data['updated_by_user_id'] = updatedByUserId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }



}

