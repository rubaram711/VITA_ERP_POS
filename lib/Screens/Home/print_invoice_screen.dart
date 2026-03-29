import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../Controllers/client_controller.dart';
import '../../Controllers/home_controller.dart';
import '../../Controllers/payment_controller.dart';
import '../../Controllers/products_controller.dart';
import '../../Models/Orders/order_model.dart';
import '../../const/Sizes.dart';
import '../../const/colors.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../const/functions.dart';

class PrintScreen extends StatefulWidget {
  const PrintScreen({super.key});

  @override
  State<PrintScreen> createState() => _PrintScreenState();
}

class _PrintScreenState extends State<PrintScreen> {
  TextEditingController fieldController = TextEditingController();
  PaymentController paymentController = Get.find();
  ProductController productController = Get.find();
  HomeController homeController = Get.find();
  ClientController clientController = Get.find();

  double itemsListHeight = 10;
  double cashedMethodsListHeight = 10;
  // double subTotal=0.0;
  // getSubTotal(){
  //   for (var entry in productController.orderItemsList.entries){
  //
  //   }
  // }
  @override
  void initState() {
    itemsListHeight = productController.orderItemsList.length * 35;
    cashedMethodsListHeight =
        paymentController.selectedCashingMethodsList.length * 25;
    // cashedMethodsListHeight=paymentController.selectedMethodsList.length*30;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Sizes.deviceHeight * 0.95,
      child: Column(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: Sizes.deviceHeight * 0.08,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: Others.divider),
                bottom: BorderSide(color: Others.divider),
              ),
            ),
            child: Center(
              child: Text(
                productController.selectedCurrency!.id ==
                        productController.companyCurrency!.id
                    ? '${productController.companyCurrency?.symbol ?? ''} ${numberWithComma(productController.totalPriceWithExchange.toString())}'
                    : '${productController.companyCurrency?.symbol ?? ''} ${numberWithComma(productController.totalPriceWithExchange.toString())} '
                          '(${productController.selectedCurrency?.symbol ?? ''} ${numberWithComma(productController.totalPrice.toString())})',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 19,
                ),
              ),
            ),
          ),
          SizedBox(
            height: Sizes.deviceHeight * 0.87,
            child: Row(
              children: [
                //payment method
                Expanded(
                  flex: 5,
                  child: Container(
                    color: Colors.white,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 20,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'payment_successful'.tr,
                                style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              gapH20,
                              const Text(
                                'You can save invoice as pdf and print it using the icons in the bottom',
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: () {
                            homeController.setSelectedTab('Home');
                            productController.resetAll();
                            paymentController.resetAll();
                            clientController.resetAll();
                          },
                          child: Container(
                            height: Sizes.deviceHeight * 0.2,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(0),
                              color: Primary.primary,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.arrow_forward_ios,
                                  color: Primary.p0,
                                  size: 20,
                                ),
                                gapW4,
                                Text(
                                  'new_order'.tr,
                                  style: TextStyle(
                                    fontSize: 17,
                                    color: Primary.p0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 9,
                  child: SizedBox(
                    height: Sizes.deviceHeight * 0.87,
                    child: PdfPreview(
                      build: (format) => _generatePdf(format, 'title'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<Uint8List> _generatePdf(PdfPageFormat format, String title) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_5, compress: true);
    DateTime now = DateTime.now();
    String formattedDate = DateFormat('dd/MM/yyyy').format(now);
    String formattedTime = DateFormat('HH:mm:ss').format(now);
    double fontSize = 7;
    final font = await rootBundle.load('assets/fonts/Tajawal-Medium.ttf');
    final arabicFont = pw.Font.ttf(font);
    final fontBold = await rootBundle.load('assets/fonts/Tajawal-Bold.ttf');
    final arabicFontBold = pw.Font.ttf(fontBold);

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.roll80,
        margin: const pw.EdgeInsets.fromLTRB(3, 10, 3, 10),
        build: (context) {
          return pw.Center(
            child: pw.Column(
              children: [
                pw.SizedBox(
                  width: 50,
                  child: pw.FittedBox(
                    child: pw.Text(
                      homeController.companyName,
                      style: pw.TextStyle(
                        // font: font,
                        fontSize: 15,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                pw.SizedBox(height: 5),
                // homeController.tin.isNotEmpty
                //     ? pw.Text(
                //         'Tax Number: ${homeController.tin}',
                //         style: pw.TextStyle(fontSize: fontSize),
                //       )
                //     : pw.SizedBox.shrink(),
                // clientController.selectedCustomerIdWithOk != '-1'
                //     ? pw.Column(
                //         children: [
                //           pw.Text(
                //             '${clientController.selectedCustomerObject!.clientNumber ?? ''}, ${clientController.selectedCustomerObject!.name}',
                //             style: pw.TextStyle(fontSize: fontSize),
                //           ),
                //           pw.SizedBox(height: 5),
                //           clientController.selectedCustomerObject?.country !=
                //                       null &&
                //                   clientController
                //                           .selectedCustomerObject
                //                           ?.city !=
                //                       null
                //               ? pw.Text(
                //                   '${clientController.selectedCustomerObject?.country}, ${clientController.selectedCustomerObject?.city}',
                //                   style: pw.TextStyle(fontSize: fontSize),
                //                 )
                //               : clientController
                //                             .selectedCustomerObject
                //                             ?.country !=
                //                         null &&
                //                     clientController
                //                             .selectedCustomerObject
                //                             ?.city ==
                //                         null
                //               ? pw.Text(
                //                   '${clientController.selectedCustomerObject?.country}',
                //                   style: pw.TextStyle(fontSize: fontSize),
                //                 )
                //               : pw.SizedBox(),
                //           pw.SizedBox(height: 5),
                //           clientController
                //                       .selectedCustomerObject
                //                       ?.phoneNumber !=
                //                   null
                //               ? pw.Text(
                //                   '(${clientController.selectedCustomerObject?.phoneCode})-'
                //                   '${clientController.selectedCustomerObject?.phoneNumber}'
                //                   '${clientController.selectedCustomerObject?.mobileNumber == null ? '' : ',  (${clientController.selectedCustomerObject?.mobileCode})'
                //                             '-${clientController.selectedCustomerObject?.mobileNumber}'}',
                //                   style: pw.TextStyle(fontSize: fontSize),
                //                 )
                //               : pw.SizedBox(),
                //           pw.SizedBox(height: 5),
                //           clientController.selectedCustomerObject?.email != null
                //               ? pw.Text(
                //                   clientController
                //                           .selectedCustomerObject
                //                           ?.email ??
                //                       '',
                //                   style: pw.TextStyle(fontSize: fontSize),
                //                 )
                //               : pw.SizedBox(),
                //           pw.SizedBox(height: 5),
                //           clientController.selectedCustomerObject?.taxId !=
                //                       null ||
                //                   '${clientController.selectedCustomerObject?.taxId}' ==
                //                       '0'
                //               ? pw.Text(
                //                   '${'tax_number'.tr}: ${clientController.selectedCustomerObject?.taxId}',
                //                   style: pw.TextStyle(fontSize: fontSize),
                //                 )
                //               : pw.SizedBox(),
                //           pw.SizedBox(width: 120, child: pw.Divider()),
                //         ],
                //       )
                //     : pw.SizedBox(),
                // pw.SizedBox(height: 5),
                // pw.Row(
                //   mainAxisAlignment: pw.MainAxisAlignment.start,
                //   children: [
                //     pw.Text(
                //       '${'served_by'.tr} ${homeController.useName}',
                //       style: pw.TextStyle(fontSize: fontSize),
                //     ),
                //   ],
                // ),
                pw.SizedBox(height: 5),
                // pw.Row(
                //   mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                //   children: [
                //     pw.Text(
                //       '$formattedDate $formattedTime',
                //       style: pw.TextStyle(fontSize: fontSize),
                //     ),
                //     pw.Text(
                //       paymentController.isReprinted
                //           ? 'Reprinted invoice'
                //           : 'Invoice',
                //       style: pw.TextStyle(fontSize: fontSize),
                //     ),
                //     pw.Text(
                //       paymentController.invoiceNumber,
                //       style: pw.TextStyle(fontSize: fontSize),
                //     ),
                //     pw.SizedBox(width: 10),
                //   ],
                // ),
                // pw.SizedBox(height: 10),
                // pw.Container(
                //   margin: const pw.EdgeInsets.symmetric(horizontal: 3),
                //   child: pw.Table(
                //     border: pw.TableBorder.all(color: PdfColors.white),
                //     children: [
                //       pw.TableRow(
                //         children: [
                //           pw.Container(
                //             width: 50, // Set specific width for the id cell
                //             child: pw.Text(
                //               'Qty',
                //               style: pw.TextStyle(fontSize: fontSize),
                //             ),
                //             decoration: pw.BoxDecoration(
                //               border: pw.Border.all(color: PdfColors.white),
                //             ),
                //           ),
                //           pw.Container(
                //             width: 98, // Set specific width for the name cell
                //             child: pw.Text(
                //               'Description',
                //               style: pw.TextStyle(fontSize: fontSize),
                //             ),
                //             decoration: pw.BoxDecoration(
                //               border: pw.Border.all(color: PdfColors.white),
                //             ),
                //           ),
                //           pw.Container(
                //             width: 90, // Set specific width for the price cell
                //             child: pw.Text(
                //               'Amount',
                //               style: pw.TextStyle(fontSize: fontSize),
                //             ),
                //             decoration: pw.BoxDecoration(
                //               border: pw.Border.all(color: PdfColors.white),
                //             ),
                //           ),
                //         ],
                //       ),
                //     ],
                //   ),
                // ),
                // pw.Divider(endIndent: 5),
                // pw.Container(
                //   margin: const pw.EdgeInsets.symmetric(horizontal: 3),
                //   child: pw.Table(
                //     border: pw.TableBorder.all(color: PdfColors.white),
                //     children: [
                //       for (var entry
                //           in productController.orderItemsList.entries)
                //         pw.TableRow(
                //           children: [
                //             pw.Container(
                //               width: 50,
                //               height: 25,
                //               child: pw.Row(
                //                 mainAxisAlignment: pw.MainAxisAlignment.start,
                //                 // crossAxisAlignment: pw.CrossAxisAlignment.start,
                //                 children: [
                //                   pw.Text(
                //                     '${entry.value.quantity}',
                //                     style: pw.TextStyle(
                //                       fontSize: fontSize,
                //                       font: arabicFont,
                //                     ),
                //                   ),
                //                 ],
                //               ),
                //               decoration: pw.BoxDecoration(
                //                 border: pw.Border.all(color: PdfColors.white),
                //               ),
                //             ),
                //             pw.Container(
                //               width: 98, // Set specific width for the name cell
                //               height: 25,
                //               child: pw.Row(
                //                 mainAxisAlignment: pw.MainAxisAlignment.start,
                //                 // crossAxisAlignment: pw.CrossAxisAlignment.start,
                //                 children: [
                //                   pw.Text(
                //                     entry.value.item?.itemName ?? '',
                //                     textDirection: pw.TextDirection.rtl,
                //                     style: pw.TextStyle(
                //                       fontSize: fontSize,
                //                       font: arabicFont,
                //                     ),
                //                   ),
                //                 ],
                //               ),
                //               decoration: pw.BoxDecoration(
                //                 border: pw.Border.all(color: PdfColors.white),
                //               ),
                //             ),
                //             pw.Container(
                //               width:
                //                   90, // Set specific width for the price cell
                //               height: 25,
                //               child: pw.Row(
                //                 mainAxisAlignment: pw.MainAxisAlignment.start,
                //                 // crossAxisAlignment: pw.CrossAxisAlignment.start,
                //                 children: [
                //                   pw.Text(
                //                     '${numberWithComma(entry.value.lineTotal ?? '0')} ${productController.selectedCurrency?.symbol ?? ''}',
                //                     style: pw.TextStyle(
                //                       fontSize: fontSize,
                //                       font: arabicFont,
                //                     ),
                //                   ),
                //                 ],
                //               ),
                //               decoration: pw.BoxDecoration(
                //                 border: pw.Border.all(color: PdfColors.white),
                //               ),
                //             ),
                //           ],
                //         ),
                //     ],
                //   ),
                // ),
                //
                // pw.SizedBox(height: 10),
                // pw.Divider(endIndent: 5),
                // // pw.SizedBox(height: 10),
                // pw.Container(
                //   margin: const pw.EdgeInsets.symmetric(horizontal: 3),
                //   child: pw.Table(
                //     border: pw.TableBorder.all(color: PdfColors.white),
                //     children: [
                //       pw.TableRow(
                //         children: [
                //           pw.Container(
                //             width: 50, // Set specific width for the id cell
                //             child: pw.Text(''),
                //             decoration: pw.BoxDecoration(
                //               border: pw.Border.all(color: PdfColors.white),
                //             ),
                //           ),
                //           pw.Container(
                //             width: 50, // Set specific width for the id cell
                //             child: pw.Text(''),
                //             decoration: pw.BoxDecoration(
                //               border: pw.Border.all(color: PdfColors.white),
                //             ),
                //           ),
                //           pw.Container(
                //             width: 50, // Set specific width for the name cell
                //             child: pw.Text(
                //               'subtotal',
                //               style: pw.TextStyle(fontSize: fontSize),
                //             ),
                //             decoration: pw.BoxDecoration(
                //               border: pw.Border.all(color: PdfColors.white),
                //             ),
                //           ),
                //           pw.Container(
                //             width: 90, // Set specific width for the price cell
                //             child: pw.Text(
                //               numberWithComma(
                //                 productController.subtotal.toString(),
                //               ),
                //               style: pw.TextStyle(fontSize: fontSize),
                //             ),
                //             decoration: pw.BoxDecoration(
                //               border: pw.Border.all(color: PdfColors.white),
                //             ),
                //           ),
                //         ],
                //       ),
                //     ],
                //   ),
                // ),
                // pw.SizedBox(height: 10),
                // homeController.companySubjectToVat == '1'
                //     ? pw.Container(
                //         margin: const pw.EdgeInsets.symmetric(horizontal: 3),
                //         child: pw.Table(
                //           border: pw.TableBorder.all(color: PdfColors.white),
                //           children:
                //               productController.selectedCurrency!.id ==
                //                   productController.companyCurrency!.id
                //               ? [
                //                   pw.TableRow(
                //                     children: [
                //                       pw.Container(
                //                         width:
                //                             50, // Set specific width for the id cell
                //                         child: pw.Text(''),
                //                         decoration: pw.BoxDecoration(
                //                           border: pw.Border.all(
                //                             color: PdfColors.white,
                //                           ),
                //                         ),
                //                       ),
                //                       pw.Container(
                //                         width:
                //                             50, // Set specific width for the id cell
                //                         child: pw.Text(
                //                           'VAT'.tr,
                //                           style: pw.TextStyle(
                //                             fontSize: fontSize,
                //                           ),
                //                         ),
                //                         decoration: pw.BoxDecoration(
                //                           border: pw.Border.all(
                //                             color: PdfColors.white,
                //                           ),
                //                         ),
                //                       ),
                //                       pw.Container(
                //                         width:
                //                             50, // Set specific width for the name cell
                //                         child: pw.Text(
                //                           productController
                //                                   .selectedCurrency
                //                                   ?.symbol ??
                //                               '',
                //                           style: pw.TextStyle(
                //                             fontSize: fontSize,
                //                           ),
                //                         ),
                //                         decoration: pw.BoxDecoration(
                //                           border: pw.Border.all(
                //                             color: PdfColors.white,
                //                           ),
                //                         ),
                //                       ),
                //                       pw.Container(
                //                         width:
                //                             90, // Set specific width for the price cell
                //                         child: pw.Text(
                //                           numberWithComma(
                //                             productController.taxesSum
                //                                 .toString(),
                //                           ),
                //                           style: pw.TextStyle(
                //                             fontSize: fontSize,
                //                           ),
                //                         ),
                //                         decoration: pw.BoxDecoration(
                //                           border: pw.Border.all(
                //                             color: PdfColors.white,
                //                           ),
                //                         ),
                //                       ),
                //                     ],
                //                   ),
                //                 ]
                //               : [
                //                   pw.TableRow(
                //                     children: [
                //                       pw.Container(
                //                         width:
                //                             50, // Set specific width for the id cell
                //                         child: pw.Text(''),
                //                         decoration: pw.BoxDecoration(
                //                           border: pw.Border.all(
                //                             color: PdfColors.white,
                //                           ),
                //                         ),
                //                       ),
                //                       pw.Container(
                //                         width:
                //                             50, // Set specific width for the id cell
                //                         child: pw.Text(
                //                           'VAT'.tr, //'VAT 11%'.tr,
                //                           style: pw.TextStyle(
                //                             fontSize: fontSize,
                //                           ),
                //                         ),
                //                         decoration: pw.BoxDecoration(
                //                           border: pw.Border.all(
                //                             color: PdfColors.white,
                //                           ),
                //                         ),
                //                       ),
                //                       pw.Container(
                //                         width:
                //                             50, // Set specific width for the name cell
                //                         child: pw.Text(
                //                           productController
                //                                   .selectedCurrency
                //                                   ?.symbol ??
                //                               '',
                //                           style: pw.TextStyle(
                //                             fontSize: fontSize,
                //                           ),
                //                         ),
                //                         decoration: pw.BoxDecoration(
                //                           border: pw.Border.all(
                //                             color: PdfColors.white,
                //                           ),
                //                         ),
                //                       ),
                //                       pw.Container(
                //                         width:
                //                             90, // Set specific width for the price cell
                //                         child: pw.Text(
                //                           numberWithComma(
                //                             productController.taxesSum
                //                                 .toString(),
                //                           ),
                //                           style: pw.TextStyle(
                //                             fontSize: fontSize,
                //                           ),
                //                         ),
                //                         decoration: pw.BoxDecoration(
                //                           border: pw.Border.all(
                //                             color: PdfColors.white,
                //                           ),
                //                         ),
                //                       ),
                //                     ],
                //                   ),
                //                   pw.TableRow(
                //                     children: [
                //                       pw.Container(
                //                         width:
                //                             50, // Set specific width for the id cell
                //                         child: pw.Text(''),
                //                         decoration: pw.BoxDecoration(
                //                           border: pw.Border.all(
                //                             color: PdfColors.white,
                //                           ),
                //                         ),
                //                       ),
                //                       pw.Container(
                //                         width:
                //                             50, // Set specific width for the id cell
                //                         child: pw.Text(''),
                //                         decoration: pw.BoxDecoration(
                //                           border: pw.Border.all(
                //                             color: PdfColors.white,
                //                           ),
                //                         ),
                //                       ),
                //                       pw.Container(
                //                         width:
                //                             50, // Set specific width for the name cell
                //                         child: pw.Text(
                //                           productController
                //                                   .companyCurrency
                //                                   ?.symbol ??
                //                               '',
                //                           style: pw.TextStyle(
                //                             fontSize: fontSize,
                //                           ),
                //                         ),
                //                         decoration: pw.BoxDecoration(
                //                           border: pw.Border.all(
                //                             color: PdfColors.white,
                //                           ),
                //                         ),
                //                       ),
                //                       pw.Container(
                //                         width:
                //                             90, // Set specific width for the price cell
                //                         child: pw.Text(
                //                           numberWithComma(
                //                             productController
                //                                 .taxesSumWithExchange
                //                                 .toString(),
                //                           ),
                //                           style: pw.TextStyle(
                //                             fontSize: fontSize,
                //                           ),
                //                         ),
                //                         decoration: pw.BoxDecoration(
                //                           border: pw.Border.all(
                //                             color: PdfColors.white,
                //                           ),
                //                         ),
                //                       ),
                //                     ],
                //                   ),
                //                 ],
                //         ),
                //       )
                //     : pw.SizedBox(),
                // pw.SizedBox(height: 10),
                // productController.totalDiscount != 0
                //     ? pw.Container(
                //         margin: const pw.EdgeInsets.symmetric(horizontal: 3),
                //         child: pw.Table(
                //           border: pw.TableBorder.all(color: PdfColors.white),
                //           children: [
                //             pw.TableRow(
                //               children: [
                //                 pw.Container(
                //                   width:
                //                       50, // Set specific width for the id cell
                //                   child: pw.Text(''),
                //                   decoration: pw.BoxDecoration(
                //                     border: pw.Border.all(
                //                       color: PdfColors.white,
                //                     ),
                //                   ),
                //                 ),
                //                 pw.Container(
                //                   width:
                //                       50, // Set specific width for the id cell
                //                   child: pw.Text(
                //                     'discount'.tr,
                //                     style: pw.TextStyle(fontSize: fontSize),
                //                   ),
                //                   decoration: pw.BoxDecoration(
                //                     border: pw.Border.all(
                //                       color: PdfColors.white,
                //                     ),
                //                   ),
                //                 ),
                //                 pw.Container(
                //                   width:
                //                       50, // Set specific width for the name cell
                //                   child: pw.Text(
                //                     productController
                //                             .selectedCurrency
                //                             ?.symbol ??
                //                         '',
                //                     style: pw.TextStyle(fontSize: fontSize),
                //                   ),
                //                   decoration: pw.BoxDecoration(
                //                     border: pw.Border.all(
                //                       color: PdfColors.white,
                //                     ),
                //                   ),
                //                 ),
                //                 pw.Container(
                //                   width:
                //                       90, // Set specific width for the price cell
                //                   child: pw.Text(
                //                     numberWithComma(
                //                       productController.totalDiscount
                //                           .toString(),
                //                     ),
                //                     style: pw.TextStyle(fontSize: fontSize),
                //                   ),
                //                   decoration: pw.BoxDecoration(
                //                     border: pw.Border.all(
                //                       color: PdfColors.white,
                //                     ),
                //                   ),
                //                 ),
                //               ],
                //             ),
                //           ],
                //         ),
                //       )
                //     : pw.SizedBox(),
                // pw.SizedBox(height: 10),
                // pw.Container(
                //   margin: const pw.EdgeInsets.symmetric(horizontal: 3),
                //   child: pw.Table(
                //     border: pw.TableBorder.all(color: PdfColors.white),
                //     children:
                //         productController.selectedCurrency!.id ==
                //             productController.companyCurrency!.id
                //         ? [
                //             pw.TableRow(
                //               children: [
                //                 pw.Container(
                //                   width:
                //                       50, // Set specific width for the id cell
                //                   child: pw.Text(''),
                //                   decoration: pw.BoxDecoration(
                //                     border: pw.Border.all(
                //                       color: PdfColors.white,
                //                     ),
                //                   ),
                //                 ),
                //                 pw.Container(
                //                   width:
                //                       50, // Set specific width for the id cell
                //                   child: pw.Text(
                //                     'total'.tr,
                //                     style: pw.TextStyle(fontSize: fontSize),
                //                   ),
                //                   decoration: pw.BoxDecoration(
                //                     border: pw.Border.all(
                //                       color: PdfColors.white,
                //                     ),
                //                   ),
                //                 ),
                //                 pw.Container(
                //                   width:
                //                       50, // Set specific width for the name cell
                //                   child: pw.Text(
                //                     productController
                //                             .selectedCurrency
                //                             ?.symbol ??
                //                         '',
                //                     style: pw.TextStyle(fontSize: fontSize),
                //                   ),
                //                   decoration: pw.BoxDecoration(
                //                     border: pw.Border.all(
                //                       color: PdfColors.white,
                //                     ),
                //                   ),
                //                 ),
                //                 pw.Container(
                //                   width:
                //                       90, // Set specific width for the price cell
                //                   child: pw.Text(
                //                     numberWithComma(
                //                       productController.totalPrice.toString(),
                //                     ),
                //                     style: pw.TextStyle(fontSize: fontSize),
                //                   ),
                //                   decoration: pw.BoxDecoration(
                //                     border: pw.Border.all(
                //                       color: PdfColors.white,
                //                     ),
                //                   ),
                //                 ),
                //               ],
                //             ),
                //           ]
                //         : [
                //             pw.TableRow(
                //               children: [
                //                 pw.Container(
                //                   width:
                //                       50, // Set specific width for the id cell
                //                   child: pw.Text(''),
                //                   decoration: pw.BoxDecoration(
                //                     border: pw.Border.all(
                //                       color: PdfColors.white,
                //                     ),
                //                   ),
                //                 ),
                //                 pw.Container(
                //                   width:
                //                       50, // Set specific width for the id cell
                //                   child: pw.Text(
                //                     'total'.tr,
                //                     style: pw.TextStyle(fontSize: fontSize),
                //                   ),
                //                   decoration: pw.BoxDecoration(
                //                     border: pw.Border.all(
                //                       color: PdfColors.white,
                //                     ),
                //                   ),
                //                 ),
                //                 pw.Container(
                //                   width:
                //                       50, // Set specific width for the name cell
                //                   child: pw.Text(
                //                     productController
                //                             .selectedCurrency
                //                             ?.symbol ??
                //                         '',
                //                     style: pw.TextStyle(fontSize: fontSize),
                //                   ),
                //                   decoration: pw.BoxDecoration(
                //                     border: pw.Border.all(
                //                       color: PdfColors.white,
                //                     ),
                //                   ),
                //                 ),
                //                 pw.Container(
                //                   width:
                //                       90, // Set specific width for the price cell
                //                   child: pw.Text(
                //                     numberWithComma(
                //                       productController.totalPrice.toString(),
                //                     ),
                //                     style: pw.TextStyle(fontSize: fontSize),
                //                   ),
                //                   decoration: pw.BoxDecoration(
                //                     border: pw.Border.all(
                //                       color: PdfColors.white,
                //                     ),
                //                   ),
                //                 ),
                //               ],
                //             ),
                //             pw.TableRow(
                //               children: [
                //                 pw.Container(
                //                   width:
                //                       50, // Set specific width for the id cell
                //                   child: pw.Text(''),
                //                   decoration: pw.BoxDecoration(
                //                     border: pw.Border.all(
                //                       color: PdfColors.white,
                //                     ),
                //                   ),
                //                 ),
                //                 pw.Container(
                //                   width:
                //                       50, // Set specific width for the id cell
                //                   child: pw.Text(''),
                //                   decoration: pw.BoxDecoration(
                //                     border: pw.Border.all(
                //                       color: PdfColors.white,
                //                     ),
                //                   ),
                //                 ),
                //                 pw.Container(
                //                   width:
                //                       50, // Set specific width for the name cell
                //                   child: pw.Text(
                //                     productController.companyCurrency?.symbol ??
                //                         '',
                //                     style: pw.TextStyle(fontSize: fontSize),
                //                   ),
                //                   decoration: pw.BoxDecoration(
                //                     border: pw.Border.all(
                //                       color: PdfColors.white,
                //                     ),
                //                   ),
                //                 ),
                //                 pw.Container(
                //                   width:
                //                       90, // Set specific width for the price cell
                //                   child: pw.Text(
                //                     numberWithComma(
                //                       productController.totalPriceWithExchange
                //                           .toString(),
                //                     ),
                //                     style: pw.TextStyle(fontSize: fontSize),
                //                   ),
                //                   decoration: pw.BoxDecoration(
                //                     border: pw.Border.all(
                //                       color: PdfColors.white,
                //                     ),
                //                   ),
                //                 ),
                //               ],
                //             ),
                //           ],
                //   ),
                // ),
                // pw.Divider(endIndent: 5),
                // pw.Container(
                //   margin: const pw.EdgeInsets.symmetric(horizontal: 3),
                //   child: pw.Row(
                //     mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                //     children: [
                //       pw.Text(
                //         '${'remaining'.tr}: ${productController.selectedCurrency?.symbol ?? ''} ${numberWithComma(paymentController.remainingWithExchange.toString())}    ',
                //         textAlign: pw.TextAlign.center,
                //         style: pw.TextStyle(
                //           color: PdfColors.black,
                //           fontSize: fontSize,
                //           // fontWeight: FontWeight.bold,
                //         ),
                //       ),
                //       productController.selectedCurrency!.id ==
                //               productController.companyCurrency!.id
                //           ? pw.SizedBox()
                //           : pw.Text(
                //               '${productController.companyCurrency?.symbol ?? ''} ${numberWithComma(paymentController.primaryCurrencyRemaining.toString())}',
                //               textAlign: pw.TextAlign.center,
                //               style: pw.TextStyle(
                //                 color: PdfColors.black,
                //                 fontSize: fontSize,
                //                 // fontWeight: FontWeight.bold,
                //               ),
                //             ),
                //       pw.SizedBox(width: 10),
                //     ],
                //   ),
                // ),
                // pw.Divider(endIndent: 5),
                // pw.Container(
                //   margin: const pw.EdgeInsets.symmetric(horizontal: 3),
                //   child: pw.Row(
                //     mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                //     children: [
                //       pw.Text(
                //         '${'change'.tr}: ${productController.selectedCurrency?.symbol ?? ''} ${numberWithComma(paymentController.changeWithExchange.toString())}    ',
                //         textAlign: pw.TextAlign.center,
                //         style: pw.TextStyle(
                //           color: PdfColors.black,
                //           fontSize: fontSize,
                //           // fontWeight: FontWeight.bold,
                //         ),
                //       ),
                //       productController.selectedCurrency!.id ==
                //               productController.companyCurrency!.id
                //           ? pw.SizedBox()
                //           : pw.Text(
                //               '${productController.companyCurrency?.symbol ?? ''} ${numberWithComma(paymentController.primaryCurrencyChange.toString())}',
                //               textAlign: pw.TextAlign.center,
                //               style: pw.TextStyle(
                //                 color: PdfColors.black,
                //                 fontSize: fontSize,
                //                 // fontWeight: FontWeight.bold,
                //               ),
                //             ),
                //       pw.SizedBox(width: 10),
                //     ],
                //   ),
                // ),
                // pw.Divider(endIndent: 5),
                // // pw.SizedBox(height: 3),
                // paymentController.selectedCashingMethodsList.isNotEmpty
                //     ? pw.SizedBox(
                //         height: cashedMethodsListHeight,
                //         child: pw.ListView.builder(
                //           itemCount: paymentController
                //               .selectedCashingMethodsList
                //               .length,
                //           // itemCount: paymentController.selectedMethodsList.keys.toList().length,
                //           itemBuilder: (context, index) {
                //             // var keys = paymentController.selectedMethodsList.keys.toList();
                //             // Map methodInfo= paymentController.selectedMethodsList[keys[index]];
                //             Payments methodInfo = paymentController
                //                 .selectedCashingMethodsList[index];
                //             return pw.Container(
                //               padding: const pw.EdgeInsets.symmetric(
                //                 vertical: 5,
                //                 horizontal: 3,
                //               ),
                //               child: pw.Row(
                //                 mainAxisAlignment: pw.MainAxisAlignment.start,
                //                 children: [
                //                   pw.Text(
                //                     methodInfo.cashingMethod?.title ?? '',
                //                     style: pw.TextStyle(fontSize: fontSize),
                //                   ),
                //                   pw.SizedBox(width: 5),
                //                   pw.Container(
                //                     width: 70,
                //                     child: pw.Text(
                //                       methodInfo.currency!.id ==
                //                               productController
                //                                   .companyCurrency
                //                                   ?.id
                //                           ? numberWithComma(
                //                               double.parse(
                //                                 methodInfo.amount ?? '0',
                //                               ).toString(),
                //                             )
                //                           : numberWithComma(
                //                               double.parse(
                //                                 methodInfo.amount ?? '0',
                //                               ).toString(),
                //                             ),
                //                       textAlign: pw.TextAlign.right,
                //                       style: pw.TextStyle(fontSize: fontSize),
                //                     ),
                //                   ),
                //                   pw.Text(
                //                     '  ${methodInfo.currency?.symbol}',
                //                     style: pw.TextStyle(fontSize: fontSize),
                //                   ),
                //                 ],
                //               ),
                //             );
                //             //   _cashedMethod(
                //             //   paymentController.selectedMethodsList[keys[index]],
                //             // );
                //           },
                //         ),
                //       )
                //     : pw.SizedBox(),
                pw.Divider(endIndent: 5),
                pw.SizedBox(height: 3),
                pw.Text(
                  'Thank You For Your Visit',
                  style: pw.TextStyle(fontSize: fontSize),
                ),
              ],
            ),
          );
        },
      ),
    );

    return pdf.save();
  }
}

class PrintBtn extends StatefulWidget {
  const PrintBtn({
    super.key,
    required this.onTapFunction,
    required this.text,
    required this.icon,
  });
  final Function onTapFunction;
  final String text;
  final IconData icon;

  @override
  State<PrintBtn> createState() => _PrintBtnState();
}

class _PrintBtnState extends State<PrintBtn> {
  bool isHovered = false;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        widget.onTapFunction();
      },
      onHover: (val) {
        if (val) {
          setState(() {
            isHovered = true;
          });
        } else {
          setState(() {
            isHovered = false;
          });
        }
      },
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            decoration: BoxDecoration(
              color: isHovered
                  ? Primary.primary.withAlpha((0.2 * 255).toInt())
                  : Others.divider,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(widget.icon, size: 20, color: Colors.black87),
                gapW6,
                Text(
                  widget.text,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
