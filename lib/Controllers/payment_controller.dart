
import 'package:get/get.dart';
import 'package:vita_pos/Controllers/products_controller.dart';
import '../Backend/CurrenciesAndRates/get_rate.dart';
import '../Backend/get_cashing_methods.dart';
import '../Models/Orders/order_model.dart';
import '../Models/cashing_methods_model.dart';
import '../Models/currency_model.dart';
import '../const/functions.dart';

class PaymentController extends GetxController{
  double latestRateInPaymentPage=1;
  getRateInPaymentPage()async{
    if(productController.companyCurrency!.id==  paymentCurrency?.id){
      latestRateInPaymentPage=1;
    }else {
      var res=await getRateToConvertBetweenCurrencies(
          '${productController.companyCurrency?.id??0}',
          '${paymentCurrency?.id ?? 0}');
      if(res['success']==true){
        latestRateInPaymentPage=res['data'];
      }else{
        latestRateInPaymentPage=1;
      }
    }
  }


  int selectedTypeIndex = 1;
  String selectedInvoiceType = 'estimate';
  setSelectedTypeIndex(int val) {
    selectedTypeIndex = val;
    update();
  }
  setSelectedType(String val) {
    selectedInvoiceType = val;
    update();
  }

   bool isReprinted=false;
   setIsReprintedInvoice(bool val){
     isReprinted=val;
     update();
   }
  int selectedCashMethodOption = 2;
  setSelectedCashMethodOption (int val){
    selectedCashMethodOption = val;
    update();
  }

  String invoiceNumber='0';
  // Map selectedMethodsList={};
  List<Payments> selectedCashingMethodsList=[];
  String clickedPaymentMethodeId='1';
  int clickedPaymentMethodeIndex=1;
  bool isClickedPaymentMethodeVisa=false;
  bool isClickedPaymentMethodeMaster=false;
  double primaryCurrencyRemaining=0.0;
  double primaryCurrencyChange=0.0;
  double remainingWithExchange=0.0;
  double changeWithExchange=0.0;
  Currency? paymentCurrency;
  String enteredValue='0';

  bool isOnAccountSelected=false;
  int onAccountIndex=-1;
  // String selectedOrderId='';
  // setSelectedOrderId(String newValue){
  //   selectedOrderId=newValue;
  //   update();
  // }

  setOnAccountIndex(int value){
    onAccountIndex=value;
    update();
  }


  List<CashingMethods> cashingMethodsList = [];

  bool isCashingMethodsFetched = false;
  getCashingMethodsFromBack() async {
    cashingMethodsList.clear();
    isCashingMethodsFetched = false;
    update();

    final List<CashingMethods> list = await getCashingMethods('');

    if (list.isNotEmpty) {
      cashingMethodsList = list;
    }

    isCashingMethodsFetched = true;
    update();
  }



  resetAll(){
    isReprinted=false;
    isOnAccountSelected=false;
      invoiceNumber='0';
      selectedCashingMethodsList=[];
      clickedPaymentMethodeId='1';
      clickedPaymentMethodeIndex=1;
      primaryCurrencyRemaining=0.0;
      primaryCurrencyChange=0.0;
      remainingWithExchange=0.0;
      changeWithExchange=0.0;
      paymentCurrency=productController.companyCurrency;
      enteredValue='${productController.totalPriceWithExchange}';
      // enteredValue=paymentCurrency=='USD'?'${productController.totalPriceWithExchange}':'${productController.totalPrice}';
      update();
  }

  setInvoiceNumber(String value){
    invoiceNumber=value;
    update();
  }

  setIsOnAccountSelected(bool value){
    isOnAccountSelected=value;
    update();
  }

  setEnteredValue(String value){
    enteredValue=value;
    update();
  }

  setRemainingValue(double value){
    primaryCurrencyRemaining=value;
    remainingWithExchange= primaryCurrencyRemaining*double.parse('$latestRateInPaymentPage');
    update();
  }

  addToPaymentMethodList(List<CashingMethods> orderItem){
    cashingMethodsList = [];
    cashingMethodsList.addAll(orderItem);
    update();
  }

  addToSelectedMethodsList(Payments orderItem){
    selectedCashingMethodsList.add(orderItem);
    update();
  }
  removeFromSelectedMethodsList(Payments orderItem){
    selectedCashingMethodsList.remove(orderItem);
    update();
  }
  //
  // addToSelectedMethodsList(String id,Map orderItem){
  //   selectedMethodsList[id]=orderItem;
  //   update();
  // }
  // removeFromSelectedMethodsList(String id){
  //   selectedMethodsList.remove(id);
  //   update();
  // }

  setPriceInCashMethod(int index,String newPrice){
    selectedCashingMethodsList[index].amount= newPrice;
    update;
  }
  // setAuthCodeInCashMethod(int index,String authCode){
  //   selectedCashingMethodsList[index]['authCode']= authCode;
  //   update;
  // }

  setCurrencyInCashMethod(int index ,Currency newValue){
    selectedCashingMethodsList[index].currency= newValue;
    update;
  }


  setPaymentCurrency(Currency newVal){
    paymentCurrency=newVal;
    update();
  }

  setClickedPaymentMethodeId(String newVal){
    clickedPaymentMethodeId=newVal;
    update();
  }

  setClickedPaymentMethodeIndex(int index){
    clickedPaymentMethodeIndex=index;
    update();
  }
  setIsClickedPaymentMethodeVisa(bool val){
    isClickedPaymentMethodeVisa=val;
    isClickedPaymentMethodeMaster=!val;
    update();
  }
  setIsClickedPaymentMethodeMaster(bool val){
    isClickedPaymentMethodeVisa=!val;
    isClickedPaymentMethodeMaster=val;
    update();
  }

  setIsClickedPaymentMethodeVisaOrMaster(bool val){
    isClickedPaymentMethodeVisa=val;
    isClickedPaymentMethodeMaster=val;
    update();
  }

  setPriceAndCurrencyOnAccount(String price,Currency currency){
    selectedCashingMethodsList[onAccountIndex].amount=enteredValue;
    selectedCashingMethodsList[onAccountIndex].currency=currency;
    update();
  }


  ProductController productController = Get.find();



  calculateRemAndChange(){
    primaryCurrencyChange=0.0;
    changeWithExchange=0.0;
    primaryCurrencyRemaining=0.0;
    remainingWithExchange=0.0;
    double usdSum=0.0;
    double otherCurrencySum=0.0;
    double otherCurrencySumAfterExchange=0.0;
    update;
    for(int i=0;i<selectedCashingMethodsList.length;i++) {
      if(selectedCashingMethodsList[i].currency!.id==productController.companyCurrency!.id){
        usdSum += double.parse(selectedCashingMethodsList[i].amount??'0');
      }else{
        otherCurrencySum += double.parse(selectedCashingMethodsList[i].amount??'0');
        otherCurrencySumAfterExchange=otherCurrencySum/double.parse('$latestRateInPaymentPage');
      }
    }
      usdSum+=otherCurrencySumAfterExchange;
      if(usdSum>=productController.totalPriceWithExchange){
        primaryCurrencyChange=usdSum-productController.totalPriceWithExchange;
        changeWithExchange=primaryCurrencyChange*double.parse('$latestRateInPaymentPage');
        primaryCurrencyRemaining=0.0;
        remainingWithExchange=0.0;
      }else{
        primaryCurrencyRemaining=productController.totalPriceWithExchange-usdSum;
        remainingWithExchange= primaryCurrencyRemaining*double.parse('$latestRateInPaymentPage');
        primaryCurrencyChange=0.0;
        changeWithExchange=0.0;
      }
    primaryCurrencyChange=roundUp(primaryCurrencyChange,2);
    changeWithExchange=roundUp(changeWithExchange,2);
    primaryCurrencyRemaining=roundUp(primaryCurrencyRemaining,2);
    remainingWithExchange=roundUp(remainingWithExchange,2);
      update();
    }



}