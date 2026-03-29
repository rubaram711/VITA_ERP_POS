class CashTrayReport {
  Meta? meta;
  Totals? totals;
  List<Payments>? payments;
  CashSummary? cashSummary;
  List<SalesByItem>? salesByItem;

  CashTrayReport(
      {this.meta,
        this.totals,
        this.payments,
        this.cashSummary,
        this.salesByItem});

  CashTrayReport.fromJson(Map<String, dynamic> json) {
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
    totals =
    json['totals'] != null ? Totals.fromJson(json['totals']) : null;
    if (json['payments'] != null) {
      payments = <Payments>[];
      json['payments'].forEach((v) {
        payments!.add(Payments.fromJson(v));
      });
    }
    cashSummary = json['cash_summary'] != null
        ? CashSummary.fromJson(json['cash_summary'])
        : null;
    if (json['sales_by_item'] != null) {
      salesByItem = <SalesByItem>[];
      json['sales_by_item'].forEach((v) {
        salesByItem!.add(SalesByItem.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    if (totals != null) {
      data['totals'] = totals!.toJson();
    }
    if (payments != null) {
      data['payments'] = payments!.map((v) => v.toJson()).toList();
    }
    if (cashSummary != null) {
      data['cash_summary'] = cashSummary!.toJson();
    }
    if (salesByItem != null) {
      data['sales_by_item'] = salesByItem!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Meta {
  String? trayNumber;
  String? sessionNumber;
  String? sessionStartedOn;
  String? sessionEndedOn;
  String? openedAt;
  String? closedAt;
  String? cashierName;
  String? rate;

  Meta(
      {this.trayNumber,
        this.sessionNumber,
        this.sessionStartedOn,
        this.sessionEndedOn,
        this.openedAt,
        this.closedAt,
        this.cashierName,
        this.rate});

  Meta.fromJson(Map<String, dynamic> json) {
    trayNumber = json['tray_number'];
    sessionNumber = json['session_number'];
    sessionStartedOn = json['session_started_on'];
    sessionEndedOn = json['session_ended_on'];
    openedAt = json['opened_at'];
    closedAt = json['closed_at'];
    cashierName = json['cashier_name'];
    rate = json['rate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['tray_number'] = trayNumber;
    data['session_number'] = sessionNumber;
    data['session_started_on'] = sessionStartedOn;
    data['session_ended_on'] = sessionEndedOn;
    data['opened_at'] = openedAt;
    data['closed_at'] = closedAt;
    data['cashier_name'] = cashierName;
    data['rate'] = rate;
    return data;
  }
}

class Totals {
  int? invoiceCount;
  int? grossSales;
  int? refunds;
  int? netSales;

  Totals({this.invoiceCount, this.grossSales, this.refunds, this.netSales});

  Totals.fromJson(Map<String, dynamic> json) {
    invoiceCount = json['invoice_count'];
    grossSales = json['gross_sales'];
    refunds = json['refunds'];
    netSales = json['net_sales'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['invoice_count'] = invoiceCount;
    data['gross_sales'] = grossSales;
    data['refunds'] = refunds;
    data['net_sales'] = netSales;
    return data;
  }
}

class Payments {
  int? methodId;
  String? methodName;
  bool? isCash;
  int? total;

  Payments({this.methodId, this.methodName, this.isCash, this.total});

  Payments.fromJson(Map<String, dynamic> json) {
    methodId = json['method_id'];
    methodName = json['method_name'];
    isCash = json['is_cash'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['method_id'] = methodId;
    data['method_name'] = methodName;
    data['is_cash'] = isCash;
    data['total'] = total;
    return data;
  }
}

class CashSummary {
  String? opening;
  String? expected;
  String? declared;
  String? difference;
  int? short;
  String? over;

  CashSummary(
      {this.opening,
        this.expected,
        this.declared,
        this.difference,
        this.short,
        this.over});

  CashSummary.fromJson(Map<String, dynamic> json) {
    opening = json['opening'];
    expected = json['expected'];
    declared = json['declared'];
    difference = json['difference'];
    short = json['short'];
    over = json['over'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['opening'] = opening;
    data['expected'] = expected;
    data['declared'] = declared;
    data['difference'] = difference;
    data['short'] = short;
    data['over'] = over;
    return data;
  }
}

class SalesByItem {
  int? itemId;
  String? itemName;
  int? qty;
  int? total;

  SalesByItem({this.itemId, this.itemName, this.qty, this.total});

  SalesByItem.fromJson(Map<String, dynamic> json) {
    itemId = json['item_id'];
    itemName = json['item_name'];
    qty = json['qty'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['item_id'] = itemId;
    data['item_name'] = itemName;
    data['qty'] = qty;
    data['total'] = total;
    return data;
  }
}


//{
//         "meta": {
//             "tray_number": "TR00001S2600001",
//             "session_number": "S2600001",
//             "session_started_on": "S2600001",
//             "session_ended_on": "S2600001",
//             "opened_at": "2026-02-27 14:13:42",
//             "closed_at": "2026-02-27 14:14:58",
//             "cashier_name": null,
//             "rate": "12.300000"
//         },
//         "totals": {
//             "invoice_count": 2,
//             "gross_sales": 28,
//             "refunds": 0,
//             "net_sales": 28
//         },
//         "payments": [
//             {
//                 "method_id": 1,
//                 "method_name": null,
//                 "is_cash": true,
//                 "total": 200
//             }
//         ],
//         "cash_summary": {
//             "opening": "400.00",
//             "expected": "400.00",
//             "declared": "500.00",
//             "difference": "100.00",
//             "short": 0,
//             "over": "100.00"
//         },
//         "sales_by_item": [
//             {
//                 "item_id": 57,
//                 "item_name": "test updated",
//                 "qty": 7,
//                 "total": 14
//             },
//             {
//                 "item_id": 69,
//                 "item_name": "notebook",
//                 "qty": 7,
//                 "total": 14
//             }
//         ]
//     }