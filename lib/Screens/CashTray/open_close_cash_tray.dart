import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vita_pos/Backend/CashTrayBackend/close_cash_tray.dart';
import 'package:vita_pos/Backend/CashTrayBackend/get_open_cash_tray_id.dart';
import 'package:vita_pos/Backend/CashTrayBackend/open_cash_tray.dart';
import 'package:vita_pos/Screens/CashTray/cash_tray_report.dart';
import 'package:vita_pos/Widgets/reusable_add_card.dart';
import 'package:vita_pos/Widgets/reusable_btn.dart';
import '../../../Backend/Sessions/get_open_session_id.dart';
import '../../../Controllers/cash_trays_controller.dart';
import '../../../Controllers/home_controller.dart';
import '../../../Controllers/products_controller.dart';
import '../../../Widgets/custom_snak_bar.dart';
import '../../../Widgets/loading_dialog.dart';
import '../../../Widgets/reusable_text_field.dart';
import '../../../const/Sizes.dart';
import '../../../const/colors.dart';
import '../../Models/currency_model.dart';
import '../../Widgets/custom_drop_down_menu.dart';
import '../Home/search_dialog.dart';

class OpenCloseCashTray extends StatefulWidget {
  const OpenCloseCashTray({super.key});

  @override
  State<OpenCloseCashTray> createState() => _OpenCloseCashTrayState();
}

class _OpenCloseCashTrayState extends State<OpenCloseCashTray> {
  final _formKey = GlobalKey<FormState>();
  CashTraysController cashTraysController = Get.find();
  HomeController homeController = Get.find();
  ProductController productController = Get.find();


  @override
  void initState() {
    cashTraysController.cashTrayBalance = [];
    cashTraysController.getCashTrayNumberForClose();
    cashTraysController.getCashTrayNumberFromBack();
    cashTraysController.getCurrenciesFromBack();
    cashTraysController.selectedTabIndex = 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CashTraysController>(
      builder: (cont) {
        return Container(
          color: Colors.white,
          width: MediaQuery.of(context).size.width * 0.7,
          height: MediaQuery.of(context).size.height * 0.75,
          // margin: const EdgeInsets.symmetric(horizontal: 50, vertical: 30),
          // padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DialogTitle(text: 'open_close_cash_tray'.tr),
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
                gapH20,
                cont.cashTrayNumberForClose.isEmpty && cont.selectedTabIndex != 0
                    ? Text(
                        'no_open_cash_tray'.tr,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      )
                    : Text(
                        '${'cash_tray_number'.tr}: ${cont.selectedTabIndex == 0 ? cont.cashTrayNumber :  cont.cashTrayNumberForClose}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                gapH10,
                Row(
                  children: [
                    ReusableTabOpenClose(
                      index: 0,
                      text: 'open_cash_tray'.tr,
                      onTapFunc: () {
                        cashTraysController.cashTrayBalance = [];
                      },
                    ),
                    ReusableTabOpenClose(
                      index: 1,
                      text: 'close_cash_tray'.tr,
                      onTapFunc: () {
                        cashTraysController.cashTrayBalance = [];
                      },
                    ),
                  ],
                ),
                gapH10,

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cont.selectedTabIndex == 0
                              ? 'initialize_amount'.tr.toUpperCase()
                              : 'cash'.tr.toUpperCase(),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        gapH10,
                        ReusableAddCard(
                            text: cont.selectedTabIndex == 0? 'Add Initialize Amount':'Add Closing Amount',
                            onTap: (){
                              cont.addToCashTrayBalance();
                            }),
                        gapH10,
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.25,
                          child: ListView.builder(
                            itemCount: cont.cashTrayBalance.length,
                            itemBuilder: (context, index) =>
                                ReusableBalanceRow(index: index,),
                          ),
                        ),
                      ],
                    ),

                gapH32,
                !homeController.isSessionToday && cont.selectedTabIndex == 0
                    ? Tooltip(
                        message: homeController.isSessionToday
                            ? ''
                            : 'You can\'t open a new cash tray before closing this session and opening a new one.',
                        child: Container(
                          // padding: EdgeInsets.all(5),
                          width: 150,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Primary.primary,
                            border: Border.all(color: Primary.p0),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Center(
                            child: Text(
                              'open_cash_tray'.tr,
                              style: TextStyle(fontSize: 14, color: Primary.p0),
                            ),
                          ),
                        ),
                      )
                    : ReusableButtonWithColor(
                        btnText: cont.selectedTabIndex == 0
                            ? 'open_cash_tray'.tr
                            : 'close_cash_tray'.tr,
                        onTapFunction: () async {
                          if (_formKey.currentState!.validate()) {
                            if (cont.selectedTabIndex == 0) {
                              var currentSessionId = '';
                              var session = await getOpenSessionId();
                              if (session['success'] == true &&
                                  session['data'] != null) {
                                currentSessionId = '${session['data']['id']}';
                              }
                              var res = await openCashTray(
                                currentSessionId,
                                cont.cashTrayBalance,
                              );
                              if (res['success'] == true) {
                                Get.back();
                                Get.back();
                                Get.back();
                                Get.back();
                                productController.setIsCashAvailable(true);
                                CommonWidgets.snackBar(
                                  'Success',
                                  res['message'],
                                );
                                // await saveCurrentOpenSessionIdInfoLocally(
                                //     '${res['data']['id']}');
                                // ignore: use_build_context_synchronously
                              } else {
                                CommonWidgets.snackBar(
                                  'error',
                                  res['message'] ?? 'error'.tr,
                                );
                              }
                            } else {
                              if ( cont.cashTrayNumberForClose.isNotEmpty) {
                                showDialog<String>(
                                  context: context,
                                  builder: (BuildContext context) =>
                                      const AlertDialog(
                                        backgroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(9),
                                          ),
                                        ),
                                        elevation: 0,
                                        content: LoadingDialog(),
                                      ),
                                );
                                var currentCashTrayId = '';
                                var currentSessionId = '';
                                var session = await getOpenSessionId();
                                if (session['success'] == true &&
                                    session['data'] != null) {
                                  currentSessionId = '${session['data']['id']}';
                                }

                                var p = await getOpenCashTrayId(
                                  currentSessionId,
                                );

                                if (p.isNotEmpty) {
                                  currentCashTrayId = '${p['id']}';
                                }
print('uuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuu');
                                var res = await closeCashTray(
                                  currentCashTrayId,
                                  cont.cashTrayBalance,
                                );
                                Get.back();
                                if (res['success'] == true) {
                                  // Get.back();
                                  // CommonWidgets.snackBar(
                                  //     'Success', res['message']);
                                  //todo
                                  productController.setIsCashAvailable(false);
                                  var repoRes = await cont
                                      .getCashTrayReportFromBack(
                                      currentCashTrayId
                                        // '${res['data']['id']}',
                                      );
                                  if (repoRes['success'] == true) {
                                    // ignore: use_build_context_synchronously
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (BuildContext context) {
                                          return const CashTraysReport();
                                        },
                                      ),
                                    );
                                  } else {
                                    CommonWidgets.snackBar(
                                      'error',
                                      repoRes['message'],
                                    );
                                  }
                                } else {
                                  CommonWidgets.snackBar(
                                    'error',
                                    res['message'] ?? 'error'.tr,
                                  );
                                }
                              }
                            }
                          }
                        },
                        width: 150,
                        height: 50,
                      ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class ReusableTabOpenClose extends StatefulWidget {
  const ReusableTabOpenClose({
    super.key,
    required this.text,
    required this.index,
    required this.onTapFunc,
  });
  final String text;
  final int index;
  final Function onTapFunc;
  @override
  State<ReusableTabOpenClose> createState() => _ReusableTabOpenCloseState();
}

class _ReusableTabOpenCloseState extends State<ReusableTabOpenClose> {
  HomeController homeController = Get.find();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<CashTraysController>(
      builder: (cont) {
        return InkWell(
          onTap: () {
            widget.onTapFunc();
            cont.setSelectedTabIndex(widget.index);
          },
          child: Container(
            width: homeController.isMobile.value
                ? MediaQuery.of(context).size.width * 0.3
                : MediaQuery.of(context).size.width * 0.34,
            height: 45,
            // padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
            decoration: BoxDecoration(
              color: cont.selectedTabIndex == widget.index
                  ? Primary.primary
                  : Primary.p20,
              border: Border(top: BorderSide(color: Primary.primary, width: 3)),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withAlpha((0.5 * 255).toInt()),
                  spreadRadius: 0,
                  blurRadius: 0,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Center(
              child: Text(
                widget.text,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: cont.selectedTabIndex == widget.index
                      ? Colors.white
                      : Primary.primary,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class ReusableBalanceRow extends StatefulWidget {
  const ReusableBalanceRow({super.key, required this.index});
  final int index;
  @override
  State<ReusableBalanceRow> createState() => _ReusableBalanceRowState();
}

class _ReusableBalanceRowState extends State<ReusableBalanceRow> {
  CashTraysController cashTraysController = Get.find();
  HomeController homeController = Get.find();

  TextEditingController amountController = TextEditingController();
  TextEditingController currencyController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    double rowWidth = homeController.isMobile.value
        ? MediaQuery.of(context).size.width * 0.45
        : MediaQuery.of(context).size.width * 0.28;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: GetBuilder<CashTraysController>(
        builder: (cont) {
          return Row(
            children: [
              ReusableInputNumberField(
                controller: amountController,
                text: '',
                rowWidth: rowWidth,
                textFieldWidth: rowWidth,
                onChangedFunc: (value) {
                  if (value != null) {
                    cont.selectedTabIndex == 0
                        ? cashTraysController
                                  .cashTrayBalance[widget.index]
                                  .openingAmount =
                              value
                        : cashTraysController
                                  .cashTrayBalance[widget.index]
                                  .declaredClosingAmount =
                              value;
                  }
                },
                validationFunc: (val) {
                  if (val.isEmpty) {
                    return 'required_field'.tr;
                  }
                  return null;
                },
              ),
              gapW4,
              CustomDropdownMenuWithObjects<Currency>(
                fieldWidth: MediaQuery.of(context).size.width * 0.15,
                rowWidth:  MediaQuery.of(context).size.width * 0.15,
                controller: currencyController,
                onSelected: (val) async {
                  if (val != null) {
                    cashTraysController
                            .cashTrayBalance[widget.index]
                            .currencyId =
                        val.id;
                  }
                },
                options: cont.currenciesList,
                itemLabel: (e) => e.symbol ?? '',
              ),
            ],
          );
        },
      ),
    );
  }
}
