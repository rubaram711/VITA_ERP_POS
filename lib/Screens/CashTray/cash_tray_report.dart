import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:vita_pos/Controllers/auth_controller.dart';
import 'package:vita_pos/Screens/CashTray/cash_tray_options.dart';
import 'package:vita_pos/const/functions.dart';
import '../../../Controllers/cash_trays_controller.dart';
import '../../../Controllers/payment_controller.dart';
import '../../../Controllers/products_controller.dart';
import '../../../Widgets/loading.dart';
import '../../../Widgets/page_title.dart';
import '../../../const/Sizes.dart';
import '../../../const/colors.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../Controllers/home_controller.dart';
import '../Home/home_page.dart';

class CashTraysReport extends StatefulWidget {
  const CashTraysReport({super.key});

  @override
  State<CashTraysReport> createState() => _CashTraysReportState();
}

class _CashTraysReportState extends State<CashTraysReport> {
  final CashTraysController cashTrayController = Get.find();
  String searchValue = '';
  Timer? searchOnStoppedTyping;
  bool isHomeHovered = false;
  final ProductController productController = Get.find();
  final PaymentController paymentController = Get.find();
  final AuthController authController = Get.find();
  final HomeController homeController = Get.find();
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<CashTraysController>(
        builder: (cont) {
          return Container(
            padding: EdgeInsets.symmetric(
              horizontal:homeController.isMobile.value?0: MediaQuery.of(context).size.width * 0.02,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        InkWell(
                          onTap: () async {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return const CashTrayOptions();
                                },
                              ),
                            );
                          },
                          child: Icon(
                            Icons.arrow_back,
                            size: 22,
                            // color: Colors.grey,
                            color: Primary.primary,
                          ),
                        ),
                        gapW10,
                        PageTitle(text: 'cash_trays_report'.tr),
                      ],
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      child: InkWell(
                        onHover: (val) {
                          setState(() {
                            isHomeHovered = val;
                          });
                        },
                        child: Icon(
                          Icons.home,
                          size: 30,
                          color: isHomeHovered ? Primary.primary : Colors.grey,
                        ),
                        onTap: () {
                          if(homeController.isMobile.value){
                            Navigator.pushReplacement(context, MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return const HomePage();
                                }));
                          }else{
                          homeController.selectedTab.value = 'Home';
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            Get.off(() => const HomeBody());
                          });}
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                cont.isCashTraysFetched
                    ? Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width:homeController.isMobile.value?  Sizes.deviceWidth : Sizes.deviceWidth * 0.45,
                          height: Sizes.deviceHeight * 0.85,
                          child: PdfPreview(
                            build:
                                (format) =>
                                    _generatePdf(format, 'title', context),
                          ),
                        ),
                      ],
                    )
                    : loading(),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<Uint8List> _generatePdf(
    PdfPageFormat format,
    String title,
    BuildContext context,
  ) async
  {
    // var endDivider=MediaQuery.of(context).size.width * 0.5;
    // var descriptionWidth=MediaQuery.of(context).size.width * 0.25;
    // var indent= MediaQuery.of(context).size.width * 0.15;
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);
    final font = await rootBundle.load('assets/fonts/Tajawal-Medium.ttf');
    final arabicFont = pw.Font.ttf(font);
    double fontSize = 7;
    double width = MediaQuery.of(context).size.width;
    var gapW10 = pw.SizedBox(height: 10);
    var gapH40 = pw.SizedBox(height: 40);
    var gapH4 = pw.SizedBox(height: 4);
    var gapH15 = pw.SizedBox(height: 15);
    var gapH20 = pw.SizedBox(height: 20);
    // var gapH16 = pw.SizedBox(height: 16);
    reusableTitle({required String text}) {
      return pw.Text(
        text,
        style: pw.TextStyle(
          color: PdfColors.black,
          fontSize: 10,
          fontWeight: pw.FontWeight.bold,
        ),
      );
    }

    reusableRowInReport({required String keyText, required String value, bool isBold=false}) {
      return pw.Padding(
        padding: const pw.EdgeInsets.fromLTRB(2, 5.0, 20.0, 5.0),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.SizedBox(
              width:homeController.isMobile.value? width * 0.25 : width * 0.08,
              child: pw.Text(keyText,
                  style:isBold?   pw.TextStyle(fontSize: fontSize,fontWeight: pw.FontWeight.bold):
               pw.TextStyle(fontSize: fontSize,)),
            ),
            pw.Text(value, style:isBold?   pw.TextStyle(fontSize: fontSize,fontWeight: pw.FontWeight.bold):
             pw.TextStyle(fontSize: fontSize)),
            gapW10
          ],
        ),
      );
    }

    reusableCashingMethodRowInReport({
      required String keyText,
      required String posValue,
      required String primaryValue,
      bool isBold=false
    }) {
      return pw.Padding(
        padding: const pw.EdgeInsets.fromLTRB(2, 5.0, 20.0, 5.0),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.SizedBox(
              width:homeController.isMobile.value? width * 0.25 : width * 0.05,
              child: pw.Text(keyText, style:  pw.TextStyle(fontSize: fontSize)),
            ),
            pw.SizedBox(
              width:homeController.isMobile.value? width * 0.1 : width * 0.03,
              child: pw.Text(posValue, style:isBold?   pw.TextStyle(fontSize: fontSize,fontWeight: pw.FontWeight.bold):
               pw.TextStyle(fontSize: fontSize),textAlign: pw.TextAlign.right),
            ),
            pw.SizedBox(
              width:homeController.isMobile.value? width * 0.1 : width * 0.03,
              child: pw.Text(
                primaryValue,
                style: isBold?   pw.TextStyle(fontSize: fontSize,fontWeight: pw.FontWeight.bold):
                 pw.TextStyle(fontSize: fontSize),
                textAlign: pw.TextAlign.right
              ),
            ),
            gapW10,
          ],
        ),
      );
    }

    reusableItemRowInReport({
      required String keyText,
      required String firstValue,
      required String secondValue,
      bool isBold=false
    }) {
      return pw.Padding(
        padding: const pw.EdgeInsets.fromLTRB(2, 5.0, 20.0, 5.0),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.SizedBox(
              width:homeController.isMobile.value? width * 0.25 : width * 0.05,
              child: pw.Text(keyText, textDirection: pw.TextDirection.rtl,style:  pw.TextStyle(fontSize: fontSize, font: arabicFont,)),
            ),
            pw.SizedBox(
              width:homeController.isMobile.value? width * 0.1 : width * 0.03,
              child: pw.Text(firstValue, style:isBold?   pw.TextStyle(fontSize: fontSize,fontWeight: pw.FontWeight.bold):
                pw.TextStyle(fontSize: fontSize, font: arabicFont),textAlign: pw.TextAlign.right),
            ),
            pw.SizedBox(
              width:homeController.isMobile.value? width * 0.1 : width * 0.03,
              child: pw.Text(
                  secondValue,
                style: isBold?   pw.TextStyle(fontSize: fontSize,fontWeight: pw.FontWeight.bold):
                 pw.TextStyle(fontSize: fontSize, font: arabicFont),
                textAlign: pw.TextAlign.right
              ),
            ),
            gapW10
          ],
        ),
      );
    }
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.roll80,
        margin: const pw.EdgeInsets.fromLTRB(3, 10, 0, 10),
        build: (context) {
          return pw.Column(
              mainAxisAlignment: pw.MainAxisAlignment.start,
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                reusableTitle(text: authController.user.value?.company?.name??''),
                gapH4,
                authController.user.value?.company==null
                    ? pw.SizedBox()
                    : pw.Column(
                  children: [
                    pw.Text(
                      authController.user.value?.company?.address??'',
                      style:  pw.TextStyle(fontSize: fontSize),
                    ),
                    gapH4,
                  ],
                ),
                pw.Divider(
                  height: 4,
                  color: PdfColors.black,
                  // endIndent: 250
                  thickness: 2,
                ),
                pw.Divider(
                  height: 4,
                  color: PdfColors.black,
                  thickness: 2,
                  // endIndent: 250
                ),
                gapH4,
                pw.Row(children: [reusableTitle(text: 'CASH TRAY CLOSING REPORT')]),
                gapH4,
                pw.Divider(height: 4, color: PdfColors.black, thickness: 2),
                pw.Divider(
                  height: 4,
                  color: PdfColors.black,
                  thickness: 2,
                ),
                gapH15,
                pw.Text(
                  'Pos: ${homeController.posName}       Session: ${cashTrayController.report?.meta?.sessionNumber??''}',
                  style:  pw.TextStyle(fontSize: fontSize),
                ),
                gapH15,
                pw.Text(
                  'CT: ${cashTrayController.report?.meta?.trayNumber}       User: ${authController.user.value?.name??''}',
                  style:  pw.TextStyle(fontSize: fontSize),
                ),
                gapH15,
                pw.Text(
                  '    Session Started on:    ${cashTrayController.report?.meta?.sessionStartedOn}',
                  style:  pw.TextStyle(fontSize: fontSize),
                ),
                gapH15,
                pw.Text(
                  '    Session  Ended on:    ${cashTrayController.report?.meta?.sessionEndedOn??''}',
                  style:  pw.TextStyle(fontSize: fontSize),
                ),
                // gapH15,
                // pw.Text(
                //   cashTrayController.report?.meta?.ordersString,
                //   style:  pw.TextStyle(fontSize: fontSize),
                // ),
                gapH40,
                // pw.Row(
                //   children: [
                //     pw.SizedBox(
                //       width:homeController.isMobile.value? width * 0.25 : width * 0.08,
                //       child: reusableTitle(text: 'Description'),
                //     ),
                //     reusableTitle(text: 'Amount')
                //   ],
                // ),
                // gapH4,
                // pw.Divider(
                //   color: PdfColors.black,
                // ),
                // gapH4,
                // cashTrayController.report['primaryCurrency']['name'] == cashTrayController.report['posCurrency']['name']
                //     ?
                pw.Column(
                  mainAxisAlignment: pw.MainAxisAlignment.start,
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    // reusableRowInReport(
                    //   keyText:
                    //   '${'revenues_sales'.tr} (${cashTrayController.report['primaryCurrency']['name']})',
                    //   value:
                    //   numberWithComma('${roundUp(double.parse('${cashTrayController.report['revenuesSales']}'),2)}'),
                    // ),
                    // reusableRowInReport(
                    //   keyText:
                    //   '${'paid_ins'.tr} (${cashTrayController.report['primaryCurrency']['name']})',
                    //   value:
                    //   numberWithComma('${roundUp(double.parse('${cashTrayController.report['primaryCurrencyPaidIn']}'),2)}'),
                    // ),
                    //
                    // reusableRowInReport(
                    //   keyText:
                    //   '${'paid_outs'.tr} (${cashTrayController.report['primaryCurrency']['name']})',
                    //   value:
                    //   numberWithComma('${cashTrayController.report['primaryCurrencyPaidOut']}'),
                    // ),

                    // pw.Divider(
                    //   height: 4,
                    //   color: PdfColors.black,
                    //   // endIndent: 250
                    //   thickness: 2,
                    // ),
                    // pw.Divider(
                    //   height: 4,
                    //   color: PdfColors.black,
                    //   thickness: 2,
                    //   // endIndent: 250
                    // ),
                    // gapH4,
                    // pw.Divider(
                    //   height: 4,
                    //   color: PdfColors.black,
                    //   // endIndent: 250
                    //   thickness: 2,
                    // ),
                    // pw.Divider(
                    //   height: 4,
                    //   color: PdfColors.black,
                    //   thickness: 2,
                    //   // endIndent: 250
                    // ),
                    // gapH4,
                    pw.Row(
                      children: [
                        reusableTitle(text: 'Cashing Detailed Report'),
                      ],
                    ),
                    gapH4,
                    pw.Divider(height: 4, color: PdfColors.black, thickness: 2),
                    pw.Divider(
                      height: 4,
                      // endIndent: endDivider,
                      color: PdfColors.black,
                      thickness: 2,
                    ),
                    reusableRowInReport(keyText: '',value: productController.companyCurrency?.symbol??'' ),
                    // reusableRowInReport(keyText: '',value: cashTrayController.report['primaryCurrency']['name'], ),
                    pw.Divider(
                      height: 4,
                      // endIndent: endDivider,
                      color: PdfColors.black,
                      thickness: 2,
                    ),
                    pw.ListView.builder(
                      itemCount:
                      cashTrayController
                          .report?.payments
                          ?.length ??
                          0,
                      itemBuilder:
                          (context, index) => reusableRowInReport(
                        keyText:
                        '${cashTrayController.report?.payments?[index].methodName}',
                        value:
                        numberWithComma('${roundUp(double.parse
                          ('${cashTrayController.report?.payments?[index].total}'),2)}'),
                      ),
                    ),
                    // reusableRowInReport(
                    //   keyText: 'On Account'.tr,
                    //   value:
                    //   numberWithComma('${cashTrayController.report['onAccountPrimaryCurrencyTotal'] ?? '0'}'),
                    // ),
                    // pw.Divider(
                    //   height: 4,
                    //   // endIndent: endDivider,
                    //   color: PdfColors.black,
                    //   thickness: 2,
                    // ),
                    // reusableRowInReport(keyText: 'total'.tr,
                    //     value:'${roundUp(double.parse('${cashTrayController.report['allMethodsPrimaryTotal']}'),2)}', isBold: true),
                  ],
                )
                //     : pw.Column(
                //   mainAxisAlignment: pw.MainAxisAlignment.start,
                //   crossAxisAlignment: pw.CrossAxisAlignment.start,
                //   children: [
                //     reusableRowInReport(
                //       keyText:
                //       '${'revenues_sales'.tr} (${cashTrayController.report['primaryCurrency']['name']})',
                //       value:
                //       numberWithComma('${roundUp(double.parse('${cashTrayController.report['revenuesSales']}'),2)}'),
                //     ),
                //     reusableRowInReport(
                //       keyText:
                //       '${'equivalent_in'.tr} (${cashTrayController.report['posCurrency']['name']})',
                //       value:
                //       numberWithComma('${roundUp(double.parse('${cashTrayController.report['posCurrencyEquivalent']}'),2)}'),
                //     ),
                //     reusableRowInReport(
                //       keyText: 'rate'.tr,
                //       value: numberWithComma('${cashTrayController.report['posCurrencyRate']}'),
                //     ),
                //     reusableRowInReport(
                //       keyText:
                //       '${'paid_ins'.tr} (${cashTrayController.report['primaryCurrency']['name']})',
                //       value:
                //       numberWithComma('${roundUp(double.parse('${cashTrayController.report['primaryCurrencyPaidIn']}'),2)}'),
                //     ),
                //     reusableRowInReport(
                //       keyText:
                //       '${'paid_ins'.tr} (${cashTrayController.report['posCurrency']['name']})',
                //       value:
                //       numberWithComma('${roundUp(double.parse('${cashTrayController.report['posCurrencyPaidIn']}'),2)}'),
                //     ),
                //     reusableRowInReport(
                //       keyText:
                //       '${'paid_outs'.tr} (${cashTrayController.report['primaryCurrency']['name']})',
                //       value:
                //       numberWithComma('${roundUp(double.parse('${cashTrayController.report['primaryCurrencyPaidOut']}'),2)}'),
                //     ),
                //     reusableRowInReport(
                //       keyText:
                //       '${'paid_outs'.tr} (${cashTrayController.report['posCurrency']['name']})',
                //       value:
                //       numberWithComma('${roundUp(double.parse('${cashTrayController.report['posCurrencyPaidOut']}'),2)}'),
                //     ),
                //     pw.Divider(
                //       height: 4,
                //       color: PdfColors.black,
                //       // endIndent: 250
                //       thickness: 2,
                //     ),
                //     pw.Divider(
                //       height: 4,
                //       color: PdfColors.black,
                //       thickness: 2,
                //       // endIndent: 250
                //     ),
                //     gapH4,
                //     pw.Divider(
                //       height: 4,
                //       color: PdfColors.black,
                //       // endIndent: 250
                //       thickness: 2,
                //     ),
                //     pw.Divider(
                //       height: 4,
                //       color: PdfColors.black,
                //       thickness: 2,
                //       // endIndent: 250
                //     ),
                //     gapH4,
                //     pw.Row(
                //       children: [
                //         reusableTitle(text: 'Cashing Detailed Report'),
                //       ],
                //     ),
                //     gapH4,
                //     pw.Divider(height: 4, color: PdfColors.black, thickness: 2),
                //     pw.Divider(
                //       height: 4,
                //       // endIndent: endDivider,
                //       color: PdfColors.black,
                //       thickness: 2,
                //     ),
                //     reusableCashingMethodRowInReport(
                //         keyText: '',
                //         posValue: cashTrayController.report['posCurrency']['name'],
                //         primaryValue: cashTrayController.report['primaryCurrency']['name']
                //     ),
                //     pw.Divider(
                //       height: 4,
                //       // endIndent: endDivider,
                //       color: PdfColors.black,
                //       thickness: 2,
                //     ),
                //     pw.ListView.builder(
                //       itemCount:
                //       cashTrayController
                //           .report['cashingMethodsTotals']
                //           .length  ??
                //           0,
                //       itemBuilder:
                //           (context, index) => reusableCashingMethodRowInReport(
                //         keyText:
                //         '${cashTrayController.report['cashingMethodsTotals'][index]['title']}',
                //         posValue:
                //         numberWithComma('${roundUp(double.parse('${cashTrayController.report['cashingMethodsTotals'][index]['posCurrencyValue']}'),2)}'),
                //         primaryValue:
                //         numberWithComma('${roundUp(double.parse('${cashTrayController.report['cashingMethodsTotals'][index]['primaryCurrencyValue']}'),2)}'),
                //       ),
                //     ),
                //     reusableCashingMethodRowInReport(
                //       isBold: true,
                //       keyText:
                //       'total'.tr,
                //       primaryValue:
                //       numberWithComma('${roundUp(double.parse('${cashTrayController.report['allMethodsPrimaryTotal'] ?? '0'}'),2)}'),
                //       posValue:
                //       numberWithComma('${roundUp(double.parse('${cashTrayController.report['allMethodsPosTotal'] ?? '0'}'),2)}'),
                //     ),
                //   ],
                // )
                ,
                gapH40,
                // reusableRowInReport(
                //   keyText:
                //   'begin_cash_amount'.tr,
                //   value:
                //   numberWithComma('${roundUp(double.parse('${cashTrayController.report['primaryCurrencyBeginCashAmount']}'),2)}'),
                // ),
                reusableRowInReport(
                  keyText:
                  'net_cash_due'.tr,
                  value:
                  numberWithComma('${roundUp(double.parse('${cashTrayController.report?.totals?.netSales??'0'}'),1)}'),
                ),
                reusableRowInReport(
                  keyText:
                  'gross_cash_due'.tr,
                  value:
                  numberWithComma('${roundUp(double.parse('${cashTrayController.report?.totals?.grossSales??'0'}'),2)}'),
                ),
                // reusableRowInReport(
                //   keyText:
                //   'endCashAmnt'.tr,
                //   value:
                //   numberWithComma('${roundUp(double.parse('${cashTrayController.report['primaryCurrencyEndCashAmnt']}'),2)}'),
                // ),
                // gapH40,
                reusableRowInReport(
                  keyText:
                customDoubleParse('${cashTrayController.report?.cashSummary?.short??'0'}') != 0
                      ? 'short'.tr
                      : customDoubleParse(cashTrayController.report?.cashSummary?.over??'0') != 0
                      ? 'over'.tr
                      :  'short'.tr,
                  value:
                  customDoubleParse('${cashTrayController.report?.cashSummary?.short??'0'}') != 0
                      ? numberWithComma('${roundUp(double.parse('${cashTrayController.report?.cashSummary?.short}'),2)}')
                      :  customDoubleParse(cashTrayController.report?.cashSummary?.over??'0') != 0
                      ? numberWithComma('${roundUp(double.parse('${cashTrayController.report?.cashSummary?.over}'),2)}')
                      : "0.00",
                ),
                gapH40,
                pw.Divider(
                  height: 4,
                  color: PdfColors.black,
                  // endIndent: 250
                  thickness: 2,
                ),
                pw.Divider(
                  height: 4,
                  color: PdfColors.black,
                  thickness: 2,
                  // endIndent: 250
                ),
                gapH4,
                pw.Row(children: [reusableTitle(text: 'Sales Report')]),
                gapH4,
                pw.Divider(height: 4, color: PdfColors.black, thickness: 2),
                pw.Divider(
                  height: 4,
                  // endIndent: endDivider,
                  color: PdfColors.black,
                  thickness: 2,
                ),

                reusableItemRowInReport(
                    keyText: 'Item',
                    firstValue: 'Qty',
                    secondValue: 'Total'
                ),
                pw.Divider(
                  height: 4,
                  // endIndent: endDivider,
                  color: PdfColors.black,
                  thickness: 2,
                ),
                pw.ListView.builder(
                  itemCount:
                  cashTrayController
                      .report?.salesByItem
                      ?.length ?? 0 ,
                  itemBuilder:
                      (context, index) => reusableItemRowInReport(
                    keyText:
                    '${cashTrayController.report?.salesByItem?[index].itemName}',
                    firstValue:
                    numberWithComma('${cashTrayController.report?.salesByItem?[index].qty}'),
                    secondValue:
                    numberWithComma('${roundUp(double.parse('${cashTrayController.report?.salesByItem?[index].total}'),2)}'),
                  ),
                ),
                // pw.Divider(
                //   height: 4,
                //   // endIndent: endDivider,
                //   color: PdfColors.black,
                //   thickness: 2,
                // ),
                // reusableItemRowInReport(keyText: '',firstValue:'${cashTrayController.report['salesReportTotalQty']}',
                //     secondValue: double.parse('${roundUp(double.parse('${cashTrayController.report['salesReportTotalOfTotals']}'),2)}').toString(),isBold: true),
                // gapH40,
                // pw.Divider(
                //   height: 4,
                //   color: PdfColors.black,
                //   // endIndent: 250
                //   thickness: 2,
                // ),
                // pw.Divider(
                //   height: 4,
                //   color: PdfColors.black,
                //   thickness: 2,
                //   // endIndent: 250
                // ),
                // gapH4,
                // pw.Row(children: [reusableTitle(text: 'Waste items')]),
                // gapH4,
                // pw.Divider(height: 4, color: PdfColors.black, thickness: 2),
                // pw.Divider(
                //   height: 4,
                //   // endIndent: endDivider,
                //   color: PdfColors.black,
                //   thickness: 2,
                // ),
                //
                // reusableRowInReport(
                //     keyText: 'Item',
                //     value: 'Qty',
                // ),
                // pw.Divider(
                //   height: 4,
                //   // endIndent: endDivider,
                //   color: PdfColors.black,
                //   thickness: 2,
                // ),
                // pw.ListView.builder(
                //   itemCount:
                //   cashTrayController
                //       .sortedWasteReport
                //       .length  ,
                //   itemBuilder:
                //       (context, index) => reusableRowInReport(
                //     keyText:
                //     '${cashTrayController.sortedWasteReport[index]['item_name']}',
                //     value:
                //     numberWithComma('${cashTrayController.sortedWasteReport[index]['qty']}'),
                //   ),
                // ),
                // pw.Divider(
                //   height: 4,
                //   // endIndent: endDivider,
                //   color: PdfColors.black,
                //   thickness: 2,
                // ),
                // reusableRowInReport(keyText: '',value:'${cashTrayController.report['wasteReportTotalQty']}',isBold: true),
                gapH40,
                pw.Divider(
                  height: 4,
                  color: PdfColors.black,
                  // endIndent: 250
                  thickness: 2,
                ),
                pw.Divider(
                  height: 4,
                  color: PdfColors.black,
                  thickness: 2,
                  // endIndent: 250
                ),
                gapH4,
                pw.Row(
                  children: [
                    pw.Text(
                      'Report printed by ${authController.user.value?.name}',
                      style: pw.TextStyle(
                        color: PdfColors.black,
                        fontStyle: pw.FontStyle.italic,
                        fontSize: 10,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                gapH40,
              ]
          );
          // );
        },
      ),
    );
    return pdf.save();
  }
}


