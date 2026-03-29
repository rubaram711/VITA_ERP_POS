import 'package:decimal/decimal.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:vita_pos/Backend/ProductsBackend/get_an_item.dart';
import 'package:vita_pos/Controllers/home_controller.dart';
import '../../Backend/ProductsBackend/get_products.dart';
import '../../Locale_Memory/save_user_info_locally.dart';
import '../../Screens/Home/home_content.dart';
import '../Backend/CurrenciesAndRates/get_company_currencies.dart';
import '../Backend/CurrenciesAndRates/get_rate.dart';
import '../Backend/get_all_discounts.dart';
import '../Backend/orders/show_order.dart';
import '../Models/Item/item_model.dart';
import '../Models/Orders/order_model.dart';
import '../Models/currency_model.dart';
import '../Models/discount_model.dart';
import '../const/functions.dart';

class ProductController extends GetxController {
  TextEditingController currencyController = TextEditingController();
  Currency? selectedCurrency; //todo = company currency
  Currency? companyCurrency;
  double latestRate = 1;
  List<Currency> currenciesList = [];
  bool isCurrenciesFetched = false;
  getCompanyCurrency() async {
    selectedCurrency = null;
    currencyController.clear();
    latestRate = 1;
    final p = await getCompanyCurrencies(isDefault: true);
    if (p.isNotEmpty) {
      companyCurrency = Currency.fromJson(p[0]);
      selectedCurrency = companyCurrency;
    }
    update();
  }

  getAllCurrenciesFromBack() async {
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

  setSelectedCurrency(Currency? val) {
    selectedCurrency = val;
    getRate();
    update();
  }

  //rate will be detected when select currency
  getRate() async {
    if (companyCurrency!.id == selectedCurrency?.id) {
      latestRate = 1;
    } else {
      var res = await getRateToConvertBetweenCurrencies(
        '${companyCurrency?.id ?? 0}',
        '${selectedCurrency?.id ?? 0}',
      );
      if (res['success'] == true) {
        latestRate = customDoubleParse('${res['data']}');
      } else {
        latestRate = 1;
      }
      print('llllllllllllllllll $latestRate');
    }
    changePricesWhenChangeCurrency();
    getAllProductsFromBack(refresh: true);
    // orderItemsList = {};
    calculateSummary();
    update();
  }

  changePricesWhenChangeCurrency() {
    var itemsKeys = orderItemsList.keys.toList();

    for (int i = 0; i < itemsKeys.length; i++) {
      double? originalPrice = getItemPriceById(
        orderItemsList[itemsKeys[i]]!.itemId ?? 0,
      );
      if (originalPrice != null) {
        orderItemsList[itemsKeys[i]]!.unitPrice =
            '${originalPrice * latestRate}';
        orderItemsList[itemsKeys[i]]!.unitPrice =
            '${customDoubleParse(orderItemsList[itemsKeys[i]]!.unitPrice??'0')
                - customDoubleParse(orderItemsList[itemsKeys[i]]!.discountValue
                    ??orderItemsList[itemsKeys[i]]!.customDiscountValue??'0')}';
        orderItemsList[itemsKeys[i]]!.lineTotal =
            '${customDoubleParse(orderItemsList[itemsKeys[i]]!.unitPrice??'0')
                *customDoubleParse(orderItemsList[itemsKeys[i]]!.quantity??'1')}';
      }
    }
  }

  int selectedMobileTab = 1;
  setSelectedMobileTab(int val) {
    selectedMobileTab = val;
    update();
  }

  bool isDataFetched = false;
  setIsDataFetched(bool val) {
    isDataFetched = val;
    update();
  }

  bool isWasteClicked = false;
  setIsWasteClicked(bool val) {
    isWasteClicked = val;
    update();
  }

  bool isCashAvailable = false;
  setIsCashAvailable(bool val) {
    isCashAvailable = val;
    update();
  }

  bool isShowQuantitiesOnPosChecked = true;
  setIsShowQuantitiesOnPosChecked(bool val) {
    isShowQuantitiesOnPosChecked = val;
    update();
  }

  Map<String, bool> isFirstClick = {};
  setIsFirstClickVal(String key, bool val) {
    isFirstClick[key] = val;
    update();
  }
  // String cantSellZeroMessage='';

  bool isRetrieveOrderSelected = false;
  bool isClickedPark = false;
  bool isReturnClicked = false;
  setIsClickedPark(bool value) {
    isClickedPark = value;
    update();
  }

  setIsReturnClicked(bool value) {
    isReturnClicked = value;
    update();
  }

  List<ItemModel> productsList = [];

  double? getItemPriceById(int itemId) {
    final item = productsList.firstWhereOrNull((e) => e.id == itemId);

    if (item == null) return null;

    return double.tryParse(item.unitPrice ?? '');
  }

  // bool isProductsFetched = false;
  var hasMore = true;
  var isLoading = false;
  int currentPage = 1;

  Future<void> getAllProductsFromBack({bool refresh = false}) async {
    if (refresh) {
      hasMore = true;
      isLoading = false;
      currentPage = 1;
      productsList.clear();
    }
    if (isLoading || !hasMore) return;

    isLoading = true;

    String warehouseId = await getWarehouseIdFromPref();

    final List<ItemModel> p = await getAllProducts(
      searchByBarcodeOrNameController.text,
      selectedCategoryId,
      '1',
      warehouseId,
      searchByBarcodeController.text,
      currentPage,
    );

    if (p.isNotEmpty) {
      productsList.addAll(p);
      currentPage++;
    } else {
      hasMore = false;
    }

    isLoading = false;
    update();
  }

  Future<void> getAllProductsFromBackWithSearch() async {
    isLoading = true;

    productsList.clear();
    currentPage = 1;
    hasMore = true;

    String warehouseId = await getWarehouseIdFromPref();

    final List<ItemModel> p = await getAllProducts(
      searchByBarcodeOrNameController.text,
      selectedCategoryId,
      '1',
      warehouseId,
      searchByBarcodeController.text,
      -1,
    );

    productsList = p;

    isLoading = false;
    update();
  }

  ItemModel? item;
  bool isItemFetched = false;
  String selectedItemId = '';

  setSelectedItemId(String val) {
    selectedItemId = val;
    update();
  }

  getAnItemFromBack() async {
    item = null;
    isItemFetched = false;
    // String warehouseId = await getWarehouseIdFromPref();
    // var p = await getAnItem(selectedItemId, warehouseId);
    var response = await getAnItem(selectedItemId);
    if (response['success'] == true) {
      item = ItemModel.fromJson(response['data']);
      isItemFetched = true;
    }
    update();
  }

  // String primaryCurrency = '';
  // String posCurrency = '';
  // String posCurrencyLatestRate = '';
  // String primaryCurrencyLatestRate = '1';
  double totalDiscountAsPercent = 0;
  double totalDiscount = 0;
  double totalDiscountOnTotalPriceBeforeTax = 0;
  double totalDiscountWithExchange = 0;
  String selectedOrderItemId = '';
  int selectedOrderItemIndex = -1;
  double totalPrice = 0.0;
  double totalPriceWithExchange = 0.0;
  // double latestRate = 0.0;
  bool isProductsInfoFetched = false;
  Map data = {};
  List<String> categoriesNames = [];
  List categoriesIds = [];
  String selectedCategoryId = '';
  List<DiscountModel> discountTypesList = [
    DiscountModel(id: 0, type: 'custom discount', value: '0'),
  ];
  bool isDiscountsFetched = false;
  getDiscountsFromBack() async {
    discountTypesList = [
      DiscountModel(id: 0, type: 'custom discount', value: '0'),
    ];
    isDiscountsFetched = false;
    var p = await getAllDiscounts();
    if (p.isNotEmpty) {
      discountTypesList.addAll(p);
      isDiscountsFetched = true;
      update();
    }
  }

  Map<String, OrderLines> orderItemsList = {};
  double taxesSum = 0;
  double taxesSumWithExchange = 0;
  double totalPriceBeforeTax = 0.0;

  setQuantityOfItemINOrderList(String id, String value) {
    orderItemsList[id]?.quantity = value;
    update();
  }

  setPriceOfItemINOrderList(String id, String value) {
    orderItemsList[id]?.unitPrice = value;
    update();
  }

  // ClientController clientController=Get.find();
  resetAll() {
    isRetrieveOrderSelected = false;
    totalDiscountAsPercent = 0;
    totalDiscount = 0;
    totalDiscountOnTotalPriceBeforeTax = 0;
    totalDiscountWithExchange = 0;
    selectedOrderItemId = '';
    selectedOrderItemIndex = -1;
    totalPrice = 0.0;
    totalPriceWithExchange = 0.0;
    selectedCategoryId = '';
    orderItemsList = {};
    taxesSum = 0;
    taxesSumWithExchange = 0;
    totalPriceBeforeTax = 0.0;
    update();
  }

  setTotalDiscountAsPercent(double val) {
    totalDiscountAsPercent = val;
    update();
  }

  setTotalDiscount(double val) {
    totalDiscount = val;
    totalDiscountWithExchange = double.parse(
      '${double.parse('$totalDiscount') / double.parse('$latestRate')}',
    );
    update();
  }

  setTotalDiscountOnTotalPriceBeforeTax(double val) {
    totalDiscountOnTotalPriceBeforeTax = val;
    totalDiscountWithExchange = double.parse(
      '${double.parse('$totalDiscount') / double.parse('$latestRate')}',
    );
    update();
  }

  // setLatestRate(double val){
  //     latestRate=val;
  //     update();
  // }

  setSelectedOrderItemIndex(int val) {
    selectedOrderItemIndex = val;
    update;
  }

  setSelectedOrderItemId(String val) {
    print('selectedOrderItemId $val');
    selectedOrderItemId = val;
    update;
  }

  setSelectedCategoryId(String newVal) {
    selectedCategoryId = newVal;
    update();
  }

  bool isLineDiscountSelected = false;
  setIsLineDiscountSelected(bool val) {
    isLineDiscountSelected = val;
    update();
  }

  setDiscountTypesList(List<DiscountModel> newList) {
    discountTypesList = [
      DiscountModel(id: 0, type: 'custom discount', value: '0'),
    ];
    discountTypesList.addAll(newList);
    // update();
  }

  String selectedDiscountTypeId = '0';
  setSelectedDiscountTypeId(String newVal) {
    selectedDiscountTypeId = newVal;
    update();
  }

  String selectedLineDiscountTypeId = '0';
  setSelectedLineDiscountTypeId(String newVal) {
    selectedLineDiscountTypeId = newVal;
    update();
  }

  List<double> finalPricesList = [];
  addToFinalPriceList(double val) {
    finalPricesList.add(val);
  }

  removeFromFinalPriceList(double val) {
    finalPricesList.remove(val);
  }

  recalculateTotal() {
    totalPrice = finalPricesList.reduce((a, b) => a + b);
  }

  addToOrderItemsList(String id, OrderLines orderItem) {
    orderItemsList[id] = orderItem;
    update();
  }

  removeFromOrderItemsList(String id) {
    orderItemsList.remove(id);
    update();
  }

  double subtotal = 0.0;
  double subtotalWithExchange = 0.0;
  calculateSummary() {
    totalPrice = 0.0;
    totalPriceBeforeTax = 0.0;
    taxesSum = 0.0;
    taxesSumWithExchange = 0.0;
    subtotal = 0.0;
    subtotalWithExchange = 0.0;
    update;
    var keys = orderItemsList.keys.toList();
    // print('latest $latestRate');
    for (int i = 0; i < keys.length; i++) {
      double divisor =
          customDoubleParse(orderItemsList[keys[i]]?.taxValue ?? '0') + 1;
      double quantity = customDoubleParse(
        orderItemsList[keys[i]]?.quantity ?? '0',
      );
      double price = customDoubleParse(
        orderItemsList[keys[i]]?.unitPrice ?? '0',
      );
      subtotal += customDoubleParse(
        orderItemsList[keys[i]]?.lineTotal ?? '0',
        // '${orderItemsList[keys[i]]['sign']}${orderItemsList[keys[i]]?.lineTotal??'0'}',
      );
      // if (orderItemsList[keys[i]]['sign'] == '') {
      totalPrice = customDoubleParse(
        '${Decimal.parse('$totalPrice') + Decimal.parse(orderItemsList[keys[i]]?.lineTotal ?? '0')}',
      );
      double percentTax =
          customDoubleParse(orderItemsList[keys[i]]?.taxValue ?? '0') * 100;
      if (percentTax == 0) {
        totalPriceBeforeTax += customDoubleParse(
          orderItemsList[keys[i]]?.lineTotal ?? '0',
        );
      } else {
        double productPriceBeforeTax = quantity * price / divisor;
        totalPriceBeforeTax += productPriceBeforeTax;
      }
      // } else {
      //   totalPrice = double.parse(
      //     '${Decimal.parse('$totalPrice') - Decimal.parse('${orderItemsList[keys[i]]['final_price']}')}',
      //   );
      //   if (orderItemsList[keys[i]]['percent_tax'] == 0) {
      //     totalPriceBeforeTax -= orderItemsList[keys[i]]['final_price'];
      //   } else {
      //     double productPriceBeforeTax = quantity * price / divisor;
      //     totalPriceBeforeTax -= productPriceBeforeTax;
      //   }
      // }
    }

    if (totalDiscountAsPercent != 0) {
      setTotalDiscount(
        double.parse(
          '${Decimal.parse('$totalPrice') * Decimal.parse('${totalDiscountAsPercent / 100.0}')}',
        ),
      );
      setTotalDiscountOnTotalPriceBeforeTax(
        double.parse(
          '${Decimal.parse('$totalPriceBeforeTax') * Decimal.parse('${totalPriceBeforeTax / 100.0}')}',
        ),
      );

      totalPrice = totalPrice - (totalPrice * totalDiscountAsPercent / 100.0);
      totalPriceBeforeTax =
          totalPriceBeforeTax -
          (totalPriceBeforeTax * totalDiscountAsPercent / 100.0);
    }
    taxesSum = double.parse(
      '${Decimal.parse('${totalPrice - totalPriceBeforeTax}')}',
    );
    taxesSumWithExchange = double.parse(
      '${double.parse('$taxesSum') / double.parse('$latestRate')}',
    );
    if (selectedCurrency!.id != companyCurrency!.id) {
      totalPriceWithExchange = double.parse(
        '${double.parse('$totalPrice') / double.parse('$latestRate')}',
      );
    } else {
      totalPriceWithExchange = totalPrice;
    }
    totalPrice = roundUp(totalPrice, 2);
    totalPriceWithExchange = roundUp(totalPriceWithExchange, 2);
    taxesSum = roundUp(taxesSum, 2);
    taxesSumWithExchange = roundUp(taxesSumWithExchange, 2);
    totalDiscount = roundUp(totalDiscount, 2);
    totalDiscountWithExchange = roundUp(totalDiscountWithExchange, 2);
    subtotal = roundUp(subtotal, 2);
    subtotalWithExchange = roundUp(subtotalWithExchange, 2);
    update();
  }

  setIsRetrieveOrderSelected(bool val) {
    isRetrieveOrderSelected = val;
  }

  HomeController homeController = Get.find();

  Future<Order> setSelectedOrderInfo(int id, bool isReturn) async {
    var p = await showOrder(id.toString());
    if (p['success'] == true) {
      Order order = Order.fromJson(p['data']);
      subtotal = 0.0;
      subtotalWithExchange = 0.0;
      for (OrderLines item in order.lines ?? []) {
        //  double price = 0.0,
        //      discount=0.0,
        //      posCurrencyDiscount=0.0,
        //      showInPosCurrencyPrice = 0.0;
        //  double tax = 0.0;
        //
        //
        //  if (homeController.companySubjectToVat == '1') {
        //    tax = customDoubleParse(item.taxValue??'0') / 100.0;
        //  } else {
        //    tax = 0;
        //  }
        //
        //  price = double.parse('${item.unitPrice}');//check it was price after tax
        //
        //  showInPosCurrencyPrice = double.parse('${item.unitPrice}');
        //
        //  if(item['discount_type'] != null){
        //    discount= double.parse(item['discount_type']['discount_value']) * price / 100;
        //    // price=price-discount;
        //    posCurrencyDiscount= double.parse(item['discount_type']['discount_value']) * showInPosCurrencyPrice / 100;
        //    // showInPosCurrencyPrice=showInPosCurrencyPrice-posCurrencyDiscount;
        //  }
        //
        //  Map itemMap = {
        //    'id': item.itemId,
        //    'item_name': item['item_name'],
        //    'quantity': item.quantity,
        //    // 'available_qty': 100,
        //    'tax': tax / 100,
        //    'percent_tax': tax,
        //    'discount':
        //        item['discount_type'] == null
        //            ? 0
        //            : double.parse(item['discount_type']['discount_value']) *
        //                price /
        //                100,
        //    'discount_percent':
        //        item['discount_type'] == null
        //            ? 0
        //            : double.parse(item['discount_type']['discount_value']),
        //    'discount_type_id':
        //        item['discount_type'] == null
        //            ? ''
        //            : '${item['discount_type']['id']}',
        //    'original_price': price,
        //    'price': '$showInPosCurrencyPrice',
        //    'UsdPrice': price,
        //    'final_price':
        //        double.parse('$showInPosCurrencyPrice') *
        //        double.parse('${item.quantity}'), //todo check
        //    'symbol': order.currency?.symbol ?? '',
        //    'sign': '${item.quantity}'.startsWith('-') || !isReturn ? '' : '-',
        // 'image':'',
        // 'brand':'',
        // 'description':'',
        //  };
        orderItemsList['${item.itemId}'] = item;
      }

      if (isReturn) {
        calculateSummary();
      } else {
        taxesSumWithExchange = double.parse('${order.taxTotal}');
        totalDiscount = double.parse('${order.discountTotal}');
        totalDiscountWithExchange =
            double.parse('${order.discountTotal}') * latestRate;
        taxesSum = double.parse('${order.taxTotal}');
        // totalDiscount =order['posCurrencyGrantedDiscount'] == null ||
        //     double.parse('${order['posCurrencyGrantedDiscount']}') == 0.00
        //         ? double.parse('${order.discountTotal}')
        //         : double.parse('${order['posCurrencyGrantedDiscount']}');
        // taxesSum = double.parse('${order['primaryCurrencyTaxValue']}');

        // totalDiscountWithExchange =order['primaryCurrencyGrantedDiscount'] == null ||
        //     double.parse('${order['primaryCurrencyGrantedDiscount']}') == 0.00
        //     ? double.parse('${order['primaryCurrencyDiscountValue']??'0'}')
        //     : double.parse('${order['primaryCurrencyGrantedDiscount']}');

        totalPriceWithExchange =
            double.parse('${order.grandTotal}') * latestRate;
        totalPrice = double.parse('${order.grandTotal}');

        selectedDiscountTypeId = '${order.discountId ?? '0'}';
        //todo when add granted discount
        //selectedDiscountTypeId = order['primaryCurrencyGrantedDiscount'] == null ||
        //     double.parse('${order['primaryCurrencyGrantedDiscount']}') == 0.00
        //     ? '${order.discountTotal!=null?order['discount_type']['id']:''}':'-1';
        if (order.customDiscountTotal != null) {
          selectedDiscountTypeId = '0';
          totalDiscountAsPercent = double.parse('${order.customDiscountTotal}');
          //todo calculate total discount
          // totalDiscount=double.parse('${order['posCurrencyCustomDiscountValue']}');
        }
        calculateSubTotal();
      }
      update();
      return order;
    }
    return Order();
  }

  calculateSubTotal() {
    var keys = orderItemsList.keys.toList();
    for (int i = 0; i < keys.length; i++) {
      subtotal += customDoubleParse(orderItemsList[keys[i]]?.lineTotal ?? '0');
      //     double.parse(
      //   '${orderItemsList[keys[i]]['sign']}${orderItemsList[keys[i]]['final_price']}',
      // );
    }
    subtotal = roundUp(subtotal, 2);
    subtotalWithExchange = roundUp(subtotalWithExchange, 2);
  }

  // seSignForOrderItem(String val) {
  //   orderItemsList[selectedOrderItemId]['sign'] = val;
  //   update();
  // }
}
