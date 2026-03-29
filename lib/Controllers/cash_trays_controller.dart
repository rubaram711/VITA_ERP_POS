import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:vita_pos/Backend/CashTrayBackend/get_cash_tray.dart';
import 'package:vita_pos/Models/CashTray/cash_tray_balance_model.dart';
import 'package:vita_pos/Models/CashTray/cash_tray_model.dart';

import '../Backend/CashTrayBackend/create_cash_tray.dart';
import '../Backend/CashTrayBackend/get_cash_tray_report.dart';
import '../Backend/CashTrayBackend/get_open_cash_tray_id.dart';
import '../Backend/CurrenciesAndRates/get_company_currencies.dart';
import '../Backend/Sessions/get_open_session_id.dart';
import '../Models/CashTray/cash_tray_report.dart';
import '../Models/currency_model.dart';

class CashTraysController extends GetxController {
  List<CashTrayBalance> cashTrayBalance=[] ;


  addToCashTrayBalance(){
    cashTrayBalance.add(CashTrayBalance(openingAmount: '0'));
    update();
  }

  int selectedTabIndex = 0;
  TextEditingController searchInCashTraysController = TextEditingController();

  List<CashTray> cashTraysList = [];
  String selectedCashTrayId = '';
  String selectedCashTrayName = '';
  bool isCashTraysFetched = false;

  setSelectedCashTrayId(String val) {
    selectedCashTrayId = val;
    update();
  }
  setSelectedCashTrayName(String val) {
    selectedCashTrayId = val;
    update();
  }

  getCashTraysFromBack() async {
    cashTraysList = [];
    isCashTraysFetched = false;
    var p = await getAllCashTrays(searchInCashTraysController.text);
    if (p.isNotEmpty) {
      cashTraysList = p;
      cashTraysList=cashTraysList.reversed.toList();
    }
    isCashTraysFetched = true;
    update();
  }

  String cashTrayNumber = '';
  getCashTrayNumberFromBack() async {
    var currentSessionId = '';
    var session = await getOpenSessionId();
    if (session['success'] == true && session['data']!=null) {
      currentSessionId = '${session['data']['id']}';
      var p = await getFieldsForCreateCashTray(currentSessionId);
      if (p['success'] != true) {
        cashTrayNumber = p['data']['tray_number']??'';
      }
    }
    update();
  }

  var cashTrayNumberForClose = '';
  getCashTrayNumberForClose() async {
    var currentSessionId = '';
    var session = await getOpenSessionId();
    if (session['success'] == true && session['data'] != null) {
      currentSessionId = '${session['data']['id']}';
    }

    var cashTrayRes = await getOpenCashTrayId(currentSessionId);
    if (cashTrayRes.isNotEmpty) {
      cashTrayNumberForClose = '${cashTrayRes['tray_number'] ?? ''}';
    }
    update();
  }

  CashTrayReport? report;

  Future getCashTrayReportFromBack(String cashTrayNumber) async {
    var res = await getCashTrayReport(cashTrayNumber);
    if (res['success'] == true) {
      report =CashTrayReport.fromJson(res['data']);
      update();
    }
    return res;
  }


  setSelectedTabIndex(int val) {
    selectedTabIndex = val;
    update();
  }


  List<Currency> currenciesList = [];
  bool isCurrenciesFetched = false;

  getCurrenciesFromBack({bool withUsd = true}) async {
    currenciesList.clear();
    isCurrenciesFetched = false;

    final p = await getCompanyCurrencies();

    if (p.isNotEmpty) {
      currenciesList = (p as List)
          .map((e) => Currency.fromJson(e))
          .toList()
          .reversed
          .toList();
    }

    isCurrenciesFetched = true;
    update();
  }
}
