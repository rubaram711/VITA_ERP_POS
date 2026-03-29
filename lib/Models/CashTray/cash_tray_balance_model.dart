class CashTrayBalance {
  int? id;
  int? posCashTrayId;
  int? currencyId;
  String? openingAmount;
  String? expectedAmount;
  String? declaredClosingAmount;
  String? difference;
  String? createdAt;
  String? updatedAt;

  CashTrayBalance(
      {this.id,
        this.posCashTrayId,
        this.currencyId,
        this.openingAmount,
        this.expectedAmount,
        this.declaredClosingAmount,
        this.difference,
        this.createdAt,
        this.updatedAt});

  CashTrayBalance.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    posCashTrayId = json['pos_cash_tray_id'];
    currencyId = json['currency_id'];
    openingAmount = json['opening_amount'];
    expectedAmount = json['expected_amount'];
    declaredClosingAmount = json['declared_closing_amount'];
    difference = json['difference'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['pos_cash_tray_id'] = posCashTrayId;
    data['currency_id'] = currencyId;
    data['opening_amount'] = openingAmount;
    data['expected_amount'] = expectedAmount;
    data['declared_closing_amount'] = declaredClosingAmount;
    data['difference'] = difference;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
