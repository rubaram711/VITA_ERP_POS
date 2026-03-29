import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:vita_pos/Models/Item/item_model.dart';
import 'package:vita_pos/Models/Orders/order_model.dart';

import '../../Controllers/auth_controller.dart';
import '../../Controllers/products_controller.dart';
import '../../const/functions.dart';
import 'home_content.dart';


class BarcodeScannerPage extends StatefulWidget {
  const BarcodeScannerPage({super.key});

  @override
  State<BarcodeScannerPage> createState() => _BarcodeScannerPageState();
}

class _BarcodeScannerPageState extends State<BarcodeScannerPage> {
  String _barcode = 'Scan a barcode';  // Initial placeholder text
  ProductController productController = Get.find();
  AuthController authController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Barcode Scanner'),
        // actions: [
        //   IconButton(
        //     icon: Icon(Icons.camera_alt),
        //     onPressed: () {},
        //   ),
        // ],
      ),
      body: GetBuilder<ProductController>(
        builder: (proCont) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Expanded(
                child: MobileScanner(
                  onDetect: (BarcodeCapture barcodeCapture) async {
                    // Extract barcode value from the BarcodeCapture object
                    final String code = barcodeCapture.barcodes.first.rawValue ?? 'Unknown';

                    // Update the barcode value and stop scanning
                    setState(() {
                      _barcode = code;
                      searchByBarcodeController.text=_barcode;// Display the scanned barcode value
                    });
                    await productController
                        .getAllProductsFromBackWithSearch();
                    if (proCont.productsList.length == 1) {
                      String id =
                          '${proCont.productsList[0].id}';
                      //todo check tax
                      double percentTax = getTaxationRate(proCont.productsList[0]) ;
                      double tax=percentTax/100;
                      double usdPrice = 0.0,
                          otherCurrencyPrice = 0.0;
                      if (proCont.productsList[0].priceCurrency!.id==
                         proCont.selectedCurrency!.id) {
                        setState(() {
                          usdPrice = double.parse(
                              proCont.productsList[0].unitPrice??'0');
                          otherCurrencyPrice = double.parse(
                              '${Decimal.parse('$usdPrice') * Decimal.parse('${productController.latestRate}')}');
                        });
                      } else {
                        setState(() {
                          otherCurrencyPrice = double.parse(
                              proCont.productsList[0].unitPrice??'0');
                          usdPrice = double.parse(
                              '${double.parse('$otherCurrencyPrice') / double.parse('${productController.latestRate}')}');
                        });
                      }
                      // String qty=getFirstMatchedQty(
                      //   productController.productsList[0],
                      //   authController.warehouse.warehouseNumber??'',
                      // ).toString();
                      OrderLines p = OrderLines(
                        itemId: proCont.productsList[0].id,
                        item: ItemModel(
                            itemName: proCont.productsList[0].itemName,
                            unitPrice: proCont.productsList[0].unitPrice
                        ),
                        quantity: '1',
                        taxValue: tax.toString(),
                        discountValue: '0',
                        unitPrice: otherCurrencyPrice.toString(),
                        lineTotal: otherCurrencyPrice.toString(),
                        // unitPrice: proCont.productsList[0].unitPrice??'0',
                        // lineTotal: proCont.productsList[0].unitPrice??'0',
                        );
                      proCont.addToOrderItemsList(id, p);
                      proCont.calculateSummary();
                    }

                    Get.back();
                  },
                ),
              )
            ],
          );
        }
      ),
    );
  }
}



