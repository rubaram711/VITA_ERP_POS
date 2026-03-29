import 'package:vita_pos/Models/Item/item_model.dart';

import '../Auth/user_model.dart';
import '../Client/Car/cars_in_client.dart';
import '../Client/client_model.dart';
import '../cashing_methods_model.dart';
import '../currency_model.dart';
class Order {
  int? id;
  String? invoiceNumber;
  String? status;
  String? subtotal;
  String? taxTotal;
  String? discountTotal;
  String? customDiscountTotal;
  int? discountId;
  String? grandTotal;
  String? paidTotal;
  String? remainingTotal;
  String? changeTotal;
  Currency? currency;
  ClientModel? client;
  User? user;
  User? finishedByUser;
  Cars? car;
  String? note;
  String? openedAt;
  String? closedAt;
  List<OrderLines>? lines;
  List<Payments>? payments;

  Order(
      {this.id,
        this.invoiceNumber,
        this.status,
        this.subtotal,
        this.taxTotal,
        this.discountTotal,
        this.discountId,
        this.customDiscountTotal,
        this.grandTotal,
        this.paidTotal,
        this.remainingTotal,
        this.changeTotal,
        this.currency,
        this.client,
        this.user,
        this.finishedByUser,
        this.car,
        this.note,
        this.openedAt,
        this.closedAt,
        this.lines,
        this.payments});

  Order.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    invoiceNumber = json['invoice_number'];
    status = json['status'];
    subtotal = json['subtotal'];
    taxTotal = json['tax_total'];
    discountTotal = json['discount_total'];
    customDiscountTotal = json['custom_discount_total'];
    discountId = json['discount_id'];
    grandTotal = json['grand_total'];
    paidTotal = json['paid_total'];
    remainingTotal = json['remaining_total'];
    changeTotal = json['change_total'];
    currency = json['currency'] != null
        ? Currency.fromJson(json['currency'])
        : null;
    client =
    json['client'] != null ? ClientModel.fromJson(json['client']) : null;
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    finishedByUser = json['finished_by_user'] != null
        ? User.fromJson(json['finished_by_user'])
        : null;
    car = json['car'];
    note = json['note'];
    openedAt = json['opened_at'];
    closedAt = json['closed_at'];
    if (json['lines'] != null) {
      lines = <OrderLines>[];
      json['lines'].forEach((v) {
        lines!.add(OrderLines.fromJson(v));
      });
    }
    if (json['payments'] != null) {
      payments = <Payments>[];
      json['payments'].forEach((v) {
        payments!.add(Payments.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['invoice_number'] = invoiceNumber;
    data['status'] = status;
    data['subtotal'] = subtotal;
    data['tax_total'] = taxTotal;
    data['discount_total'] = discountTotal;
    data['discount_id'] = discountId;
    data['custom_discount_total'] = customDiscountTotal;
    data['grand_total'] = grandTotal;
    data['paid_total'] = paidTotal;
    data['remaining_total'] = remainingTotal;
    data['change_total'] = changeTotal;
    if (currency != null) {
      data['currency'] = currency!.toJson();
    }
    if (client != null) {
      data['client'] = client!.toJson();
    }
    if (user != null) {
      data['user'] = user!.toJson();
    }
    if (finishedByUser != null) {
      data['finished_by_user'] = finishedByUser!.toJson();
    }
    data['car'] = car;
    data['note'] = note;
    data['opened_at'] = openedAt;
    data['closed_at'] = closedAt;
    if (lines != null) {
      data['lines'] = lines!.map((v) => v.toJson()).toList();
    }
    if (payments != null) {
      data['payments'] = payments!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}



class OrderLines {
  int? id;
  int? posInvoiceId;
  int? itemId;
  String? unitPrice;
  String? quantity;
  String? discountValue;
  String? customDiscountValue;
  int? discountId;
  String? taxValue;
  String? lineTotal;
  String? createdAt;
  String? updatedAt;
  ItemModel? item;

  OrderLines(
      {this.id,
        this.posInvoiceId,
        this.itemId,
        this.unitPrice,
        this.quantity,
        this.discountValue,
        this.taxValue,
        this.lineTotal,
        this.createdAt,
        this.updatedAt,
        this.item,
      this.discountId,
        this.customDiscountValue
      });

  OrderLines.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    posInvoiceId = json['pos_invoice_id'];
    itemId = json['item_id'];
    unitPrice = json['unit_price'];
    quantity = json['quantity'];
    discountValue = json['discount_value'];
    customDiscountValue = json['custom_discount_value'];
    discountId = json['discount_id'];
    taxValue = json['tax_value'];
    lineTotal = json['line_total'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    item = json['item'] != null ? ItemModel.fromJson(json['item']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['pos_invoice_id'] = posInvoiceId;
    data['item_id'] = itemId;
    data['unit_price'] = unitPrice;
    data['quantity'] = quantity;
    data['discount_value'] = discountValue;
    data['custom_discount_value'] = customDiscountValue;
    data['discount_id'] = discountId;
    data['tax_value'] = taxValue;
    data['line_total'] = lineTotal;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (item != null) {
      data['item'] = item!.toJson();
    }
    return data;
  }
}





class Payments {
  int? id;
  String? type;
  String? amount;
  String? exchangeRate;
  String? amountInInvoiceCurrency;
  Currency? currency;
  CashingMethods? cashingMethod;
  String? createdAt;

  Payments(
      {this.id,
        this.type,
        this.amount,
        this.exchangeRate,
        this.amountInInvoiceCurrency,
        this.currency,
        this.cashingMethod,
        this.createdAt});

  Payments.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    amount = json['amount'];
    exchangeRate = json['exchange_rate'];
    amountInInvoiceCurrency = json['amount_in_invoice_currency'];
    currency = json['currency'] != null
        ? Currency.fromJson(json['currency'])
        : null;
    cashingMethod = json['cashing_method'] != null
        ? CashingMethods.fromJson(json['cashing_method'])
        : null;
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['amount'] = amount;
    data['exchange_rate'] = exchangeRate;
    data['amount_in_invoice_currency'] = amountInInvoiceCurrency;
    if (currency != null) {
      data['currency'] = currency!.toJson();
    }
    if (cashingMethod != null) {
      data['cashing_method'] = cashingMethod!.toJson();
    }
    data['created_at'] = createdAt;
    return data;
  }
}


// class Order {
//   int? id;
//   int? companyId;
//   int? posTerminalId;
//   int? sessionId;
//   int? posCashTrayId;
//   int? userId;
//   int? finishedByUserId;
//   int? clientId;
//   int? carId;
//   int? currencyId;
//   int? discountId;
//   String? exchangeRate;
//   String? invoiceNumber;
//   String? status;
//   String? type;
//   String? subtotal;
//   String? taxTotal;
//   String? discountTotal;
//   String? grandTotal;
//   String? paidTotal;
//   String? remainingTotal;
//   String? changeTotal;
//   int? stockApplied;
//   String? note;
//   String? openedAt;
//   String? closedAt;
//   String? createdAt;
//   String? updatedAt;
//   String? deletedAt;
//   ClientModel? client;
//   Cars? car;
//   User? user;
//   User? finishedByUser;
//   Currency? currency;
//
//   Order(
//       {this.id,
//         this.companyId,
//         this.posTerminalId,
//         this.sessionId,
//         this.posCashTrayId,
//         this.userId,
//         this.finishedByUserId,
//         this.clientId,
//         this.carId,
//         this.currencyId,
//         this.discountId,
//         this.exchangeRate,
//         this.invoiceNumber,
//         this.status,
//         this.type,
//         this.subtotal,
//         this.taxTotal,
//         this.discountTotal,
//         this.grandTotal,
//         this.paidTotal,
//         this.remainingTotal,
//         this.changeTotal,
//         this.stockApplied,
//         this.note,
//         this.openedAt,
//         this.closedAt,
//         this.createdAt,
//         this.updatedAt,
//         this.deletedAt,
//         this.client,
//         this.car,
//         this.user,
//         this.finishedByUser,
//         this.currency});
//
//   Order.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     companyId = json['company_id'];
//     posTerminalId = json['pos_terminal_id'];
//     sessionId = json['session_id'];
//     posCashTrayId = json['pos_cash_tray_id'];
//     userId = json['user_id'];
//     finishedByUserId = json['finished_by_user_id'];
//     clientId = json['client_id'];
//     carId = json['car_id'];
//     currencyId = json['currency_id'];
//     discountId = json['discount_id'];
//     exchangeRate = json['exchange_rate'];
//     invoiceNumber = json['invoice_number'];
//     status = json['status'];
//     type = json['type'];
//     subtotal = json['subtotal'];
//     taxTotal = json['tax_total'];
//     discountTotal = json['discount_total'];
//     grandTotal = json['grand_total'];
//     paidTotal = json['paid_total'];
//     remainingTotal = json['remaining_total'];
//     changeTotal = json['change_total'];
//     stockApplied = json['stock_applied'];
//     note = json['note'];
//     openedAt = json['opened_at'];
//     closedAt = json['closed_at'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     deletedAt = json['deleted_at'];
//     client =
//     json['client'] != null ? ClientModel.fromJson(json['client']) : null;
//     car = json['car'] != null ? Cars.fromJson(json['car']) : null;
//     user = json['user'] != null ? User.fromJson(json['user']) : null;
//     finishedByUser = json['finished_by_user'] != null
//         ? User.fromJson(json['finished_by_user'])
//         : null;
//     currency = json['currency'] != null
//         ? Currency.fromJson(json['currency'])
//         : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['company_id'] = companyId;
//     data['pos_terminal_id'] = posTerminalId;
//     data['session_id'] = sessionId;
//     data['pos_cash_tray_id'] = posCashTrayId;
//     data['user_id'] = userId;
//     data['finished_by_user_id'] = finishedByUserId;
//     data['client_id'] = clientId;
//     data['car_id'] = carId;
//     data['currency_id'] = currencyId;
//     data['discount_id'] = discountId;
//     data['exchange_rate'] = exchangeRate;
//     data['invoice_number'] = invoiceNumber;
//     data['status'] = status;
//     data['type'] = type;
//     data['subtotal'] = subtotal;
//     data['tax_total'] = taxTotal;
//     data['discount_total'] = discountTotal;
//     data['grand_total'] = grandTotal;
//     data['paid_total'] = paidTotal;
//     data['remaining_total'] = remainingTotal;
//     data['change_total'] = changeTotal;
//     data['stock_applied'] = stockApplied;
//     data['note'] = note;
//     data['opened_at'] = openedAt;
//     data['closed_at'] = closedAt;
//     data['created_at'] = createdAt;
//     data['updated_at'] = updatedAt;
//     data['deleted_at'] = deletedAt;
//     if (client != null) {
//       data['client'] = client!.toJson();
//     }
//     if (car != null) {
//       data['car'] = car!.toJson();
//     }
//     if (user != null) {
//       data['user'] = user!.toJson();
//     }
//     if (finishedByUser != null) {
//       data['finished_by_user'] = finishedByUser!.toJson();
//     }
//     if (currency != null) {
//       data['currency'] = currency!.toJson();
//     }
//     return data;
//   }
// }


