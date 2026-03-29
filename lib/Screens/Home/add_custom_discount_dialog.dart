import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vita_pos/Controllers/products_controller.dart';
import 'package:vita_pos/Screens/Home/search_dialog.dart';
import 'package:vita_pos/Widgets/reusable_btn.dart';
import '../../../const/Sizes.dart';
import '../../../const/colors.dart';
import '../../Widgets/reusable_text_field.dart';
import '../../const/functions.dart';

TextEditingController discountController = TextEditingController();

class AddCustomDiscountDialog extends StatefulWidget {
  const AddCustomDiscountDialog({super.key});

  @override
  State<AddCustomDiscountDialog> createState() =>
      _AddCustomDiscountDialogState();
}

class _AddCustomDiscountDialogState extends State<AddCustomDiscountDialog> {
  // List discountTypesList=[
  //   'complete',
  //   'complete',
  //   'complete',
  // ];
  ProductController productController = Get.find();
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: MediaQuery.of(context).size.width * 0.3,
      height: MediaQuery.of(context).size.height * 0.7,
      // margin: const EdgeInsets.symmetric(horizontal: 50, vertical: 30),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: GetBuilder<ProductController>(
        builder: (controller) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DialogTitle(text: 'add_discount'.tr),
                  InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: CircleAvatar(
                      backgroundColor: Primary.primary,
                      radius: 15,
                      child: const Icon(
                        Icons.close_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
              gapH32,
              ReusableInputNumberField(
                controller: discountController,
                textFieldWidth: MediaQuery.of(context).size.width * 0.15,
                rowWidth: MediaQuery.of(context).size.width * 0.25,
                onChangedFunc: (value) {},
                validationFunc: (value) {},
                text: '${'discount_value'.tr} %',
              ),
              gapH20,
              ReusableButtonWithColor(
                btnText: 'apply'.tr,
                radius: 9,
                onTapFunction: () {
                  // Get.back();
                  if (controller.isLineDiscountSelected) {
                    double originalPrice=controller.getItemPriceById(controller.orderItemsList[controller.selectedOrderItemId]?.itemId??0)??0;
                    var discountValue =
                        originalPrice *
                        (double.parse(discountController.text) / 100.0);

                    controller
                        .orderItemsList[controller.selectedOrderItemId]!
                        .discountValue = null;
                    controller
                        .orderItemsList[controller.selectedOrderItemId]!
                        .customDiscountValue = discountValue.toString();
                    print('custommmmmmm ${discountValue}');
                    print('custommmmmmm ${    controller
                        .orderItemsList[controller.selectedOrderItemId]!
                        .customDiscountValue}');

                    controller
                            .orderItemsList[controller.selectedOrderItemId]
                            ?.unitPrice =
                        '${originalPrice - double.parse('$discountValue')}';

                    controller
                            .orderItemsList[controller.selectedOrderItemId]
                            ?.lineTotal =
                        '${double.parse('${controller.orderItemsList[controller.selectedOrderItemId]?.unitPrice}')
                            * double.parse('${controller.orderItemsList[controller.selectedOrderItemId]?.quantity}')}';
                    controller
                        .orderItemsList[controller.selectedOrderItemId]
                        ?.unitPrice = roundUp(
                      customDoubleParse(
                        controller
                                .orderItemsList[controller.selectedOrderItemId]
                                ?.unitPrice ??
                            '0',
                      ),
                      2,
                    ).toString();
                    controller
                        .orderItemsList[controller.selectedOrderItemId]
                        ?.lineTotal = roundUp(
                      customDoubleParse(
                        controller
                                .orderItemsList[controller.selectedOrderItemId]
                                ?.lineTotal ??
                            '0',
                      ),
                      2,
                    ).toString();
                  } else {
                    controller.setSelectedDiscountTypeId('-2');
                    controller.setTotalDiscountAsPercent(
                      double.parse(discountController.text),
                    );
                  }
                  controller.calculateSummary();
                  Get.back();
                  Get.back();
                },
                width: MediaQuery.of(context).size.width * 0.25,
                height: 50,
              ),
            ],
          );
        },
      ),
    );
  }
}
