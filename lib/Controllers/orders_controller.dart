import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../Backend/orders/get_orders.dart';
import '../Backend/orders/show_order.dart';
import '../Models/Orders/order_model.dart';




class OrdersController extends GetxController {
  List<String> filtersList = ['All Docs', 'DRAFT', 'PAID'];
  List<Order> orders = [];
  List<Order> retrieveOrders = [];
  bool isOrdersFetched = false;
  bool isRetrieveOrdersFetched = false;
  TextEditingController searchControllerInRetrieve = TextEditingController();
  TextEditingController searchController = TextEditingController();
  TextEditingController filterController = TextEditingController();



  String selectedOrderId='';
  Order? selectedOrder;
  setSelectedOrderId(String value)async{
    selectedOrderId=value;
    var res  = await showOrder(selectedOrderId);
    if(res['success']==true){
      selectedOrder=  Order.fromJson(res['data']);
    }
    update();
  }

  String selectedDocId='';
  int selectedDocIndex=-1;
  List<OrderLines> selectedDoc=[];
  setSelectedDocIdAndIndex(String value,int index){
    selectedDocId=value;
    selectedDocIndex=index;
    update();
  }
  setSelectedDoc(int id)async{
    selectedDoc=[];
    var p=await showOrder(id.toString());
    if(p['success']==true){
      Order order = Order.fromJson(p['data']);
      selectedDoc = order.lines ?? [];
    }
    update();
  }


  setSelectedOrder(Order value){
    selectedOrder=value;
    update();
  }

  setIsOrdersFetched(bool value) {
    isOrdersFetched = value;
    update();
  }

  setOrders(List<Order> value) {
    orders = value;
    update();
  }
  setIsRetrieveOrdersFetched(bool value) {
    isRetrieveOrdersFetched = value;
    update();
  }

  setRetrieveOrders(List<Order> value) {
    retrieveOrders = value;
    update();
  }

  // getAllOrdersFromBack() async {
  //   orders = [];
  //   isOrdersFetched = false;
  //   selectedDocIndex = -1;
  //   var p = await getAllOrders(searchController.text,filterController.text);
  //   orders = p;
  //   orders = orders.reversed.toList();
  //   isOrdersFetched = true;
  //   update();
  // }


  bool isLoading = false;
  var hasMore = true;
  int currentPage=1;

resetValues(){
  isOrdersFetched = false;
  isLoading = false;
  hasMore = true;
  currentPage = 1;
  orders.clear();
  update();
}

  getAllOrdersFromBack() async {
    if (isLoading || !hasMore) return;

    isLoading = true;

    final p = await getAllOrders(searchController.text,filterController.text,
      currentPage,
    );
    final newItems = p.map((e) => Order.fromJson(e)).toList();

    if (newItems.isNotEmpty) {
      orders.addAll(newItems);
      orders = orders.reversed.toList();
      currentPage++;

      if (newItems.length < 20) {
        hasMore = false;
      }
    } else {
      hasMore = false;
    }

    isLoading = false;
    isOrdersFetched = true;
    update();
  }



  bool isRetrieveLoading = false;
  var hasMoreRetrieves = true;
  int currentRetrievePage=1;

  getAllOrdersForRetrieveFromBack() async {
    if (isRetrieveLoading || !hasMoreRetrieves) return;

    isRetrieveLoading = true;
    update();

    final p = await getAllOrders(searchControllerInRetrieve.text,'draft',
      currentRetrievePage,
    );
    final newItems = p.map((e) => Order.fromJson(e)).toList();

    if (newItems.isNotEmpty) {
      retrieveOrders.addAll(newItems);
      retrieveOrders = retrieveOrders.reversed.toList();
      currentRetrievePage++;

      if (newItems.length < 20) {
        hasMoreRetrieves = false;
      }
    } else {
      hasMoreRetrieves = false;
    }

    isRetrieveLoading = false;
    isRetrieveOrdersFetched = true;
    update();
  }

}
