import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../Backend/ClientsBackend/store_client.dart';
import '../../Controllers/client_controller.dart';
import '../../Controllers/home_controller.dart';
import '../../Models/Client/Car/brand.dart';
import '../../Models/Client/Car/color.dart';
import '../../Models/Client/Car/model.dart';
import '../../Models/Client/Car/technician.dart';
import '../../Models/Client/addresses.dart';
import '../../Models/Client/client_model.dart';
import '../../Models/PriceListModel/pricelist_model.dart';
import '../../Widgets/custom_drop_down_menu.dart';
import '../../Widgets/custom_phone_filed.dart';
import '../../Widgets/custom_snak_bar.dart';
import '../../Widgets/dialog_drop_menu.dart';
import '../../Widgets/dialog_title.dart';
import '../../Widgets/loading.dart';
import '../../Widgets/page_title.dart';
import '../../Widgets/reusable_add_card.dart';
import '../../Widgets/reusable_btn.dart';
import '../../Widgets/reusable_radio_btns.dart';
import '../../Widgets/reusable_text_field.dart';
import '../../const/cars_constants.dart';
import '../../const/client_constants.dart';
import '../../const/Sizes.dart';
import '../../const/colors.dart';
import '../../const/functions.dart';

class CreateClientDialog extends StatefulWidget {
  const CreateClientDialog({super.key});

  @override
  State<CreateClientDialog> createState() => _CreateClientDialogState();
}

class _CreateClientDialogState extends State<CreateClientDialog> {
  final HomeController homeController = Get.find();



  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    clientController.resetValues();
    clientController.selectedTabIndex = 0;
    clientController.setTabsList();
    clientController.contactsAndAddressesList = [];
    clientController.carsList = [];
    clientController.salesPersonController.clear();
    clientController.getAllUsersSalesPersonFromBack();
    clientController.fetchClientCreationData();
    clientController.getCountriesFromBack();
    super.initState();
  }

  ClientController clientController = Get.find();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ClientController>(
      builder: (clientCont) {
        return Form(
          key: _formKey,
          child: Container(
            color: Colors.white,
            width: MediaQuery.of(context).size.width * 0.85,
            height: MediaQuery.of(context).size.height * 0.95,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: !clientCont.isCreationDataLoading
                ? SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ReusableHeaderOfEveryDialog(title:'create_new_client'.tr
                        ),
                        gapH32,
                        ReusableRadioBtns(
                          isRow: true,
                          groupVal: clientCont.selectedClientType,
                          title1: 'individual'.tr,
                          title2: 'company'.tr,
                          func: (value) {
                            clientCont.selectedClientType = value!;
                          },
                          width1: MediaQuery.of(context).size.width * 0.15,
                          width2: MediaQuery.of(context).size.width * 0.15,
                        ),
                        gapH16,
                        DialogTextField(
                          textEditingController:
                              clientCont.clientNumberController,
                          text: '${'client_code'.tr}*',
                          rowWidth: MediaQuery.of(context).size.width * 0.5,
                          textFieldWidth:
                              MediaQuery.of(context).size.width * 0.4,
                          validationFunc: (value) {
                            if (value.isEmpty) {
                              return 'required_field'.tr;
                            }
                            return null;
                          },
                        ),
                        gapH16,
                        DialogTextField(
                          textEditingController:
                              clientCont.clientNameController,
                          text: '${'client_name'.tr}*',
                          rowWidth: MediaQuery.of(context).size.width * 0.5,
                          textFieldWidth:
                              MediaQuery.of(context).size.width * 0.4,
                          validationFunc: (value) {
                            if (value.isEmpty) {
                              return 'required_field'.tr;
                            }
                            return null;
                          },
                        ),
                        gapH10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            DialogTextField(
                              textEditingController:
                                  clientCont.referenceController,
                              text: 'reference'.tr,
                              rowWidth:
                                  MediaQuery.of(context).size.width * 0.22,
                              textFieldWidth:
                                  MediaQuery.of(context).size.width * 0.15,
                              validationFunc: (val) {},
                            ),
                            CustomPhoneTextField(
                              textEditingController: clientCont.phoneController,
                              text: 'phone'.tr,
                              rowWidth:
                                  MediaQuery.of(context).size.width * 0.25,
                              textFieldWidth:
                                  MediaQuery.of(context).size.width * 0.2,
                              validationFunc: (String? val) {
                                if (val!.isNotEmpty && val.length < 6) {
                                  return '6_digits'.tr;
                                }
                                return null;
                              },
                              onCodeSelected: (value) {
                                clientCont.selectedPhoneCode = value;
                              },
                              onChangedFunc: (value) {
                              },
                            ),
                            DialogTextField(
                              textEditingController:
                                  clientCont.floorBldgController,
                              text: 'floor_bldg'.tr,
                              rowWidth:
                                  MediaQuery.of(context).size.width * 0.22,
                              textFieldWidth:
                                  MediaQuery.of(context).size.width * 0.15,
                              validationFunc: (val) {},
                            ),
                          ],
                        ),
                        gapH10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.22,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('title'.tr),
                                  CustomDropdownMenu(
                                    hint: 'Doctor, Miss, Mister',
                                    width:   MediaQuery.of(context).size.width *
                                        0.15,
                                    controller:
                                    clientCont.titleController,
                                    onSelected: (String? val) {
                                      clientCont.selectedTitle = val!;
                                    },
                                    options: titles,
                                  ),
                                ],
                              ),
                            ),
                            CustomPhoneTextField(
                              textEditingController:
                                  clientCont.mobileController,
                              text: 'mobile'.tr,
                              rowWidth:
                                  MediaQuery.of(context).size.width * 0.25,
                              textFieldWidth:
                                  MediaQuery.of(context).size.width * 0.2,
                              validationFunc: (val) {
                                if (val!.isNotEmpty && val.length < 6) {
                                  return '6_digits'.tr;
                                }
                                return null;
                              },
                              onCodeSelected: (value) {
                              
                                  clientCont.selectedMobileCode = value;
                           
                              },
                              onChangedFunc: (value) {
                           
                              },
                            ),
                
                            DialogTextField(
                              textEditingController:
                                  clientCont.streetController,
                              text: 'street'.tr,
                              rowWidth:
                                  MediaQuery.of(context).size.width * 0.22,
                              textFieldWidth:
                                  MediaQuery.of(context).size.width * 0.15,
                              validationFunc: (val) {},
                       
                            ),
                          ],
                        ),
                        gapH10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            DialogTextField(
                              textEditingController:
                                  clientCont.jobPositionController,
                              text: 'job_position'.tr,
                              hint: 'Sales Director,Sales...',
                              rowWidth:
                                  MediaQuery.of(context).size.width * 0.22,
                              textFieldWidth:
                                  MediaQuery.of(context).size.width * 0.15,
                              validationFunc: (val) {},
                            ),
                            DialogTextField(
                              textEditingController: clientCont.emailController,
                              text: 'email'.tr,
                              hint: 'example@gmail.com',
                              rowWidth:
                                  MediaQuery.of(context).size.width * 0.25,
                              textFieldWidth:
                                  MediaQuery.of(context).size.width * 0.2,
                              validationFunc: emailValidator,
                              // validationFunc: (String value) {
                              //   if (value.isNotEmpty &&
                              //       !RegExp(
                              //         r"^[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+-/=?^_`{|}~]+\.[a-zA-Z]+",
                              //       ).hasMatch(value)) {
                              //     return 'check_format'.tr;
                              //   }
                              // },
                            ),
                            clientCont.isCountriesFetched
                                ? SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width *
                                        0.22,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('country'.tr),
                                        CustomDropdownMenu(
                                          width:
                                          MediaQuery.of(context).size.width *
                                              0.55,
                                          controller: clientCont.countryController,
                                          onSelected: (String? val) {
                                            clientCont.selectedCountry = val!;
                                            clientCont.getCitiesFromBack(val);
                                          },
                                          options: clientCont.countriesNamesList,
                                        ),
                                      ],
                                    ),
                                  )
                                : SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width *
                                        0.22,
                                    child: loading(),
                                  ),
                          ],
                        ),
                        gapH10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            DialogTextField(
                              textEditingController:
                                  clientCont.taxNumberController,
                              text: 'tax_number'.tr,
                              rowWidth:
                                  MediaQuery.of(context).size.width * 0.22,
                              textFieldWidth:
                                  MediaQuery.of(context).size.width * 0.15,
                              validationFunc: (String val) {
                                if (clientCont.selectedClientType == 2 &&
                                    val.isEmpty) {
                                  return 'required_field'.tr;
                                }
                                return null;
                              },
                            ),
                            DialogTextField(
                              textEditingController:
                                  clientCont.websiteController,
                              text: 'website'.tr,
                              hint: 'www.example.com',
                              rowWidth:
                                  MediaQuery.of(context).size.width * 0.25,
                              textFieldWidth:
                                  MediaQuery.of(context).size.width * 0.2,
                              validationFunc: (String value) {
                              },
                            ),
                   
                            clientCont.isCitiesFetched
                                ? SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width *
                                        0.22,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('city'.tr),
                                        CustomDropdownMenu(
                                          width: MediaQuery.of(context).size.width *
                                              0.55,
                                          controller:
                                          clientCont.cityController,
                                          onSelected: (String? val) {
                                            clientCont
                                                .cityController
                                                .text =
                                            val!;
                                            clientCont.selectedCity =
                                                val;
                                          },
                                          options: clientCont
                                              .citiesNamesList,
                                        ),
                                      ],
                                    ),
                                  )
                                : SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width *
                                        0.22,
                                    child: loading(),
                                  ),
                          ],
                        ),
                        gapH40,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 0.0,
                              direction: Axis.horizontal,
                              children: clientCont.tabsList
                                  .map(
                                    (element) => ReusableBuildTabChipItem(
                                      index: clientCont.tabsList.indexOf(element),
                                      isClicked:
                                          clientCont.selectedTabIndex ==
                                              clientCont.tabsList.indexOf(element),
                                      name: element,
                                      function: () {
                                        clientCont.selectedTabIndex = clientCont.tabsList
                                            .indexOf(element);
                                      },
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal:
                                MediaQuery.of(context).size.width * 0.01,
                            vertical: 25,
                          ),
                          height: 600,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(6),
                              bottomRight: Radius.circular(6),
                            ),
                            color: Colors.white,
                          ),
                          child: Column(
                            children: [
                              clientCont.selectedTabIndex == 0
                                  ? Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ReusableInputNumberField(
                                          controller: clientCont
                                              .grantedDiscountController,
                                          textFieldWidth:
                                              MediaQuery.of(
                                                context,
                                              ).size.width *
                                              0.15,
                                          rowWidth:
                                              MediaQuery.of(
                                                context,
                                              ).size.width *
                                              0.25,
                                          onChangedFunc: (val) {},
                                          validationFunc: (value) {},
                                          text: 'granted_discount'.tr,
                                        ),
                                        gapH20,
                                        Row(
                                          children: [
                                            Expanded(
                                              child: ListTile(
                                                title: Text(
                                                  'show_in_POS'.tr,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                  ),
                                                ),
                                                leading: Obx(() => Checkbox(
                                                  value: clientCont.isActiveInPosChecked.value,
                                                  onChanged: (value) {
                                                    clientCont.isActiveInPosChecked.value = value!;
                                                  },
                                                )),
                                              ),
                                            ),
                                          ],
                                        ),
                                        gapH20,
                                        Row(
                                          children: [
                                            Expanded(
                                              child: ListTile(
                                                title: Text(
                                                  'blocked'.tr,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                  ),
                                                ),
                                                leading:  Obx(() => Checkbox(
                                                  value: clientCont.isBlockedChecked.value,
                                                  onChanged: (value) {
                                                    clientCont.isBlockedChecked.value = value!;
                                                  },
                                                )),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    )
                                  : clientCont.selectedTabIndex == 1
                                  ? ContactsAndAddressesSection()
                                  : clientCont.selectedTabIndex == 2
                                  ? Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width:
                                              MediaQuery.of(
                                                context,
                                              ).size.width *
                                              0.3,
                                          child: Column(
                                            children: [
                                              CustomDropdownMenuWithObjects<Salesperson>(
                                                controller: clientCont
                                                    .salesPersonController,
                                                options: clientCont
                                                    .salesPersonList,
                                                text: 'sales_person'.tr,
                                                hint: 'search'.tr,
                                                itemLabel: (e) => e.name??'',
                                                rowWidth:
                                                MediaQuery.of(
                                                  context,
                                                ).size.width *
                                                    0.3,
                                                fieldWidth:
                                                MediaQuery.of(
                                                  context,
                                                ).size.width *
                                                    0.17,
                                                onSelected: (val) {
                                                  clientController
                                                      .setSelectedSalesPerson(
                                                      val!
                                                  );
                                                },
                                              ),
                                              gapH16,
                                              DialogDropMenu(
                                                optionsList: [''],
                                                text: '${'payment_terms'.tr}*',
                                                hint: '',
                                                rowWidth:
                                                    MediaQuery.of(
                                                      context,
                                                    ).size.width *
                                                    0.3,
                                                textFieldWidth:
                                                    MediaQuery.of(
                                                      context,
                                                    ).size.width *
                                                    0.17,
                                                onSelected: (val) {
                                                  clientCont.paymentTerm = val;
                                                },
                                              ),
                                              gapH16,
                                              CustomDropdownMenuWithObjects<PricelistModel>(
                                                controller: clientCont
                                                    .priceListController,
                                                options:
                                                clientCont.pricelistsList,
                                                itemLabel: (e) => e.name??'',
                                                text: 'pricelist'.tr,
                                                hint: '',
                                                rowWidth:
                                                MediaQuery.of(
                                                  context,
                                                ).size.width *
                                                    0.3,
                                                fieldWidth:
                                                MediaQuery.of(
                                                  context,
                                                ).size.width *
                                                    0.17,
                                                onSelected: (val) {
                                                  clientCont
                                                      .selectedPriceListId =
                                                      val!.id.toString();
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    )
                                  : clientCont.selectedTabIndex == 3
                                  ? SizedBox.shrink()
                                  : CarsSection(),
                              const Spacer(),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  TextButton(
                                    onPressed: () {
                                      clientCont.resetValues();
                                    },
                                    child: Text(
                                      'discard'.tr,
                                      style: TextStyle(
                                        decoration: TextDecoration.underline,
                                        color: Primary.primary,
                                      ),
                                    ),
                                  ),
                                  gapW24,
                                  ReusableButtonWithColor(
                                    btnText: 'save'.tr,
                                    onTapFunction: () async {
                                      if (_formKey.currentState!.validate()) {
                                        var res = await storeClient(
                                          clientCont.referenceController.text,
                                          clientCont.isActiveInPosChecked.value
                                              ? '1'
                                              : '0',
                                          clientCont
                                              .grantedDiscountController
                                              .text,
                                          clientCont.isBlockedChecked.value
                                              ? '1'
                                              : '0',
                                          clientCont.selectedClientType == 1
                                              ? 'individual'
                                              : 'company',
                                          clientCont.clientNameController.text,
                                          clientCont
                                              .clientNumberController
                                              .text,
                                          clientCont.selectedCountry,
                                          clientCont.selectedCity,
                                          '',
                                          '',
                                          clientCont.streetController.text,
                                          clientCont.floorBldgController.text,
                                          clientCont.jobPositionController.text,
                                          clientCont.selectedPhoneCode.isEmpty
                                              ? '+961'
                                              : clientCont.selectedPhoneCode,
                                          clientCont.phoneController.text,
                                          clientCont.selectedMobileCode.isEmpty
                                              ? '+961'
                                              : clientCont.selectedMobileCode,
                                          clientCont.mobileController.text,
                                          clientCont.emailController.text,
                                          clientCont.titleController.text,
                                          '',
                                          clientCont.taxNumberController.text,
                                          clientCont.websiteController.text,
                                          '',
                                          '',
                                          '',
                                          '',
                                          '',
                                          '',
                                          '',
                                          '',
                                          '',
                                          '',
                                          '',
                                          '',
                                          clientController.selectedSalesPerson==null?'': clientController.selectedSalesPerson!.id
                                              .toString(),
                                          clientCont.paymentTerm,
                                          clientCont.selectedPriceListId,
                                          clientCont
                                              .internalNoteController
                                              .text,
                                          '',
                                          clientController.contactsAndAddressesList,
                                          clientController.carsList,
                                        );
                                        if (res['success'] == true) {
                                          Get.back();

                                          CommonWidgets.snackBar(
                                            'Success',
                                            res['message'],
                                          );
                                        } else {
                                          CommonWidgets.snackBar(
                                            'error',
                                            res['message'],
                                          );
                                        }
                                      }
                                    },
                                    width: 100,
                                    height: 35,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                : loading(),
          ),
        );
      },
    );
  }
}



class ContactsAndAddressesSection extends StatefulWidget {
  const ContactsAndAddressesSection({super.key});

  @override
  State<ContactsAndAddressesSection> createState() =>
      _ContactsAndAddressesSectionState();
}

class _ContactsAndAddressesSectionState
    extends State<ContactsAndAddressesSection> {
  ClientController clientController = Get.find();
  final ScrollController _scrollController = ScrollController();
  addNewContact() {
    ContactAndAddresses contact = ContactAndAddresses(
      type: 1,
      name: '',
      title: '',
      jobPosition: '',
      phoneCode: '+961',
      phoneNumber: '',
      extension: null,
      mobileCode: '+961',
      mobileNumber: '',
      email: '',
      deliveryAddress: '',
      note: '',
      internalNote: '',
    );
    clientController.addToContactsList(contact);
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ClientController>(
      builder: (cont) {
        return Column(
          children: [
            SizedBox(
              height: cont.contactsAndAddressesList.isEmpty ? 20 : 420,
              child: ListView.builder(
                controller: _scrollController,
                itemCount: cont.contactsAndAddressesList.length,
                itemBuilder: (context, index) =>
                    ReusableContactSection(index: index),
              ),
            ),
            gapH16,
            ReusableAddCard(
              text: 'add_new_contact'.tr,
              onTap: () {
                addNewContact();
              },
            ),
          ],
        );
      },
    );
  }
}

class ReusableContactSection extends StatefulWidget {
  const ReusableContactSection({super.key, required this.index});
  final int index;
  @override
  State<ReusableContactSection> createState() => _ReusableContactSectionState();
}

class _ReusableContactSectionState extends State<ReusableContactSection> {
  ClientController clientController = Get.find();
  String selectedContactsPhoneCode = '', selectedContactsMobileCode = '';
  int selectedContactAndAddressType = 1;

  TextEditingController contactsNameController = TextEditingController();
  TextEditingController contactsPhoneController = TextEditingController();
  TextEditingController contactsTitleController = TextEditingController();
  TextEditingController contactsMobileController = TextEditingController();
  TextEditingController contactsJobPositionController = TextEditingController();
  TextEditingController contactsAddressController = TextEditingController();
  TextEditingController contactsEmailController = TextEditingController();
  TextEditingController contactsNoteController = TextEditingController();
  TextEditingController contactsExtController = TextEditingController();
  @override
  void initState() {
    // selectedContactAndAddressType=int.parse('${clientController.contactsList[widget.index]['type']??1}');
    var contact= clientController.contactsAndAddressesList[widget.index];
    selectedContactsPhoneCode =contact.phoneCode ?? '+961';
    selectedContactsMobileCode =contact.mobileCode ?? '+961';
    contactsNameController.text =contact.name ??'';
    contactsTitleController.text =contact.title??'';
    contactsPhoneController.text =contact.phoneNumber??'';
    contactsMobileController.text =contact.mobileNumber??'';
    contactsJobPositionController.text =contact.jobPosition??'';
    contactsAddressController.text =contact.deliveryAddress??'';
    contactsEmailController.text =contact.email??'';
    contactsNoteController.text =contact.internalNote??'';
    contactsExtController.text =contact.extension == null
        ? ''
        : contact.extension!.toString();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ClientController>(
      builder: (cont) {
        return Container(
          margin: const EdgeInsets.only(top: 20.0),
          padding: EdgeInsets.all(5),
          decoration: BoxDecoration(
            border: Border.all(
              color: Primary.primary.withAlpha((0.2 * 255).toInt()),
            ),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Contact Selection used to add the contact information of personnel within the company (e.g., CEO, CFO, ...).',
                  ),
                  InkWell(
                    onTap: (){
                      cont.removeFromContactsList(widget.index);
                    },
                    child: Icon(Icons.delete_forever_outlined),
                  )
                ],
              ),
              gapH28,
              GetBuilder<HomeController>(
                builder: (homeCont) {
                  double miniRowWidth = MediaQuery.of(context).size.width * 0.19;
                  double smallRowWidth =  MediaQuery.of(context).size.width * 0.22;
                  double smallTextFieldWidth =MediaQuery.of(context).size.width * 0.15;
                  double middleRowWidth =  MediaQuery.of(context).size.width * 0.25;
                  double middleTextFieldWidth = MediaQuery.of(context).size.width * 0.2;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          DialogTextField(
                            textEditingController: contactsNameController,
                            text: 'name'.tr,
                            rowWidth: smallRowWidth,
                            textFieldWidth: smallTextFieldWidth,
                            validationFunc: (val) {},
                            onChangedFunc: (val) {
                              cont.updateContactName(widget.index, val);
                            },
                          ),
                          CustomPhoneTextField(
                            textEditingController: contactsPhoneController,
                            text: 'phone'.tr,
                            initialValue: selectedContactsPhoneCode,
                            rowWidth: middleRowWidth,
                            textFieldWidth: middleTextFieldWidth,
                            validationFunc: (String? val) {
                              if (val!.isEmpty) {
                                return 'required_field'.tr;
                              }
                              if (val.isNotEmpty && val.length < 6) {
                                return '6_digits'.tr;
                              }
                              return null;
                            },
                            onCodeSelected: (value) {
                              cont.updateContactPhoneCode(widget.index, value);
                              setState(() {
                                selectedContactsPhoneCode = value;
                              });
                            },
                            onChangedFunc: (value) {
                              cont.updateContactPhoneNumber(
                                widget.index,
                                value,
                              );
                            },
                          ),
                          ReusableInputNumberField(
                            controller: contactsExtController,
                            text: 'ext'.tr,
                            rowWidth: miniRowWidth,
                            textFieldWidth: smallTextFieldWidth,
                            validationFunc: (val) {},
                            onChangedFunc: (val) {
                              cont.updateContactExtension(
                                widget.index,
                                int.parse(val),
                              );
                            },
                          ),
                        ],
                      ),
                      gapH10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: smallRowWidth,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('title'.tr),
                                CustomDropdownMenu(
                                  width: smallTextFieldWidth,
                                  controller: contactsTitleController,
                                  onSelected: (String? val) {
                                    cont.updateContactTitle(widget.index, val!);
                                  },
                                  options: titles,
                                ),
                              ],
                            ),
                          ),
                          CustomPhoneTextField(
                            textEditingController: contactsMobileController,
                            text: 'mobile'.tr,
                            initialValue: selectedContactsMobileCode,
                            rowWidth: middleRowWidth,
                            textFieldWidth: middleTextFieldWidth,
                            validationFunc: (val) {
                              if (val!.isNotEmpty && val.length < 6) {
                                return '6_digits'.tr;
                              }
                              return null;
                            },
                            onCodeSelected: (value) {
                              setState(() {
                                selectedContactsMobileCode = value;
                              });
                              cont.updateContactMobileCode(widget.index, value);
                            },
                            onChangedFunc: (value) {
                              cont.updateContactMobileNumber(
                                widget.index,
                                value,
                              );
                            },
                          ),
                          DialogTextField(
                            textEditingController: contactsAddressController,
                            text: 'address'.tr,
                            rowWidth: miniRowWidth,
                            textFieldWidth: smallTextFieldWidth,
                            validationFunc: (val) {},
                            onChangedFunc: (val) {
                              cont.updateContactDeliveryAddress(
                                widget.index,
                                val,
                              );
                            },
                          ),
                        ],
                      ),
                      gapH10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          DialogTextField(
                            textEditingController:
                            contactsJobPositionController,
                            text: 'job_position'.tr,
                            hint: 'Sales Director,Sales...',
                            rowWidth: smallRowWidth,
                            textFieldWidth: smallTextFieldWidth,
                            validationFunc: (val) {},
                            onChangedFunc: (val) {
                              cont.updateContactJobPosition(widget.index, val);
                            },
                          ),
                          DialogTextField(
                            textEditingController: contactsEmailController,
                            text: 'email'.tr,
                            hint: 'example@gmail.com',
                            rowWidth: middleRowWidth,
                            textFieldWidth: middleTextFieldWidth,
                            validationFunc: emailValidator,
                            onChangedFunc: (val) {
                              cont.updateContactEmail(widget.index, val);
                            },
                          ),
                          SizedBox(width: miniRowWidth),
                        ],
                      ),
                    ],
                  );
                },
              ),
              gapH48,
              TextField(
                controller: contactsNoteController,
                maxLines: 6,
                decoration: InputDecoration(
                  hintText: 'note.....',
                  hintStyle: const TextStyle(
                    fontStyle: FontStyle.italic,
                    color: Colors.grey,
                  ),
                  contentPadding: const EdgeInsets.all(16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide(
                      color: Primary.primary.withAlpha((0.2 * 255).toInt()),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide(
                      color: Primary.primary.withAlpha((0.2 * 255).toInt()),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide(
                      width: 1,
                      color: Primary.primary.withAlpha((0.4 * 255).toInt()),
                    ),
                  ),
                ),
                onChanged: (val) {
                  cont.updateContactNote(widget.index, val);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class CarsSection extends StatefulWidget {
  const CarsSection({super.key});
  @override
  State<CarsSection> createState() => _CarsSectionState();
}

class _CarsSectionState extends State<CarsSection> {
  ClientController clientController = Get.find();
  final ScrollController _scrollController = ScrollController();
  @override
  void initState() {
    if (!clientController.isAttributesFetched) {
      clientController.getAllCarsAttributesFromBack();
    }
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ClientController>(
      builder: (cont) {
        return cont.isAttributesFetched
            ? Column(
          children: [
            SizedBox(
              height: cont.carsList.isEmpty ? 20 : 360,
              child: ListView.builder(
                controller: _scrollController,
                itemCount: cont.carsList.length,
                itemBuilder: (context, index) =>
                    ReusableCarSection(index: index),
              ),
            ),
            gapH16,
            ReusableAddCard(
              text: 'add_new_car'.tr,
              onTap: () {
                clientController.addNewCar();
                Future.delayed(const Duration(milliseconds: 100), () {
                  if (_scrollController.hasClients) {
                    _scrollController.animateTo(
                      _scrollController.position.maxScrollExtent,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                    );
                  }
                });
              },
            ),
          ],
        )
            : Center(child: loading());
      },
    );
  }
}

class ReusableCarSection extends StatefulWidget {
  const ReusableCarSection({super.key, required this.index});
  final int index;
  @override
  State<ReusableCarSection> createState() => _ReusableCarSectionState();
}

class _ReusableCarSectionState extends State<ReusableCarSection> {
  ClientController clientController = Get.find();
  List<String> years = [];
  TextEditingController faxController = TextEditingController();
  TextEditingController odometerController = TextEditingController();
  TextEditingController colorController = TextEditingController();
  TextEditingController technicianController = TextEditingController();
  TextEditingController chassisNoController = TextEditingController();
  TextEditingController registrationController = TextEditingController();
  TextEditingController brandController = TextEditingController();
  TextEditingController commentController = TextEditingController();
  TextEditingController modelController = TextEditingController();
  TextEditingController yearController = TextEditingController();
  TextEditingController ratingController = TextEditingController();

  List<String> carsModelsNames = [];
  List<String> carsModelsIds = [];


  List<CarModels> carsModels = [];

  @override
  void initState() {
    years = generateYears();
    final car = clientController.carsList[widget.index];

    brandController.text = car.brandName ?? '';
    modelController.text = car.modelName ?? '';
    colorController.text = car.colorName ?? '';
    technicianController.text = car.techName ?? '';
    odometerController.text = car.odometer?.toString() ?? '';
    yearController.text = car.year ?? '';
    ratingController.text = car.rating ?? '';
    commentController.text = car.comment ?? '';
    registrationController.text=car.plateNumber??'';
    chassisNoController.text=car.chassisNumber??'';
    faxController.text=car.carFax??'';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ClientController>(
      builder: (cont) {
        return Container(
          margin: const EdgeInsets.only(top: 20.0),
          padding: EdgeInsets.all(5),
          decoration: BoxDecoration(
            border: Border.all(
              color: Primary.primary.withAlpha((0.2 * 255).toInt()),
            ),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // gapH28,
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: (){
                      cont.removeFromCarsListList(widget.index);
                    },
                    child: Icon(Icons.delete_forever_outlined),
                  )
                ],
              ),
              gapH4,
              GetBuilder<HomeController>(
                builder: (homeCont) {
                  double smallRowWidth = MediaQuery.of(context).size.width * 0.22;
                  double smallTextFieldWidth = MediaQuery.of(context).size.width * 0.15;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          DialogTextField(
                            textEditingController: registrationController,
                            text: 'registration'.tr,
                            rowWidth: smallRowWidth,
                            textFieldWidth: smallTextFieldWidth,
                            validationFunc: (val) {},
                            onChangedFunc: (val) {
                              cont.updateCarRegistration(widget.index, val);
                            },
                          ),
                          DialogTextField(
                            textEditingController: chassisNoController,
                            text: 'chassis_no'.tr,
                            hint: '',
                            rowWidth: smallRowWidth,
                            textFieldWidth: smallTextFieldWidth,
                            validationFunc: (val) {},
                            onChangedFunc: (val) {
                              cont.updateCarChassisNo(widget.index, val);
                            },
                          ),
                          DialogTextField(
                            textEditingController: faxController,
                            text: 'car_fax'.tr,
                            rowWidth: smallRowWidth,
                            textFieldWidth: smallTextFieldWidth,
                            validationFunc: (val) {},
                            onChangedFunc: (val) {
                              cont.updateCarFax(widget.index, val);
                            },
                          ),
                        ],
                      ),
                      gapH10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SmartDropdownWithObjects<CarBrand>(
                            rowWidth: smallRowWidth,
                            fieldWidth: smallTextFieldWidth,
                            controller: brandController,
                            options: cont.brands,
                            text: 'brand'.tr,
                            hint: '${'search'.tr}...',
                            itemLabel: (brand) => brand.name ?? '',
                            onSelected: (brand) {
                              cont.updateCarBrand(widget.index, brand);
                              cont.updateCarModel(widget.index, null);
                              modelController.clear();
                              setState(() {
                                carsModels = cont.getModelsByBrand(brand.id!);
                              });
                            },
                          ),

                          cont.isModelsFetched
                              ? SmartDropdownWithObjects<CarModels>(
                            rowWidth: smallRowWidth,
                            fieldWidth: smallTextFieldWidth,
                            controller: modelController,
                            options: carsModels,
                            text: 'model'.tr,
                            hint: '${'search'.tr}...',
                            itemLabel: (model) => model.name ?? '',
                            onSelected: (model) {
                              cont.updateCarModel(widget.index, model);
                            },
                          )

                              : loading(),
                          SizedBox(
                            width: smallRowWidth,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('year'.tr),
                                CustomDropdownMenu(
                                  width: smallTextFieldWidth,
                                  controller: yearController,
                                  onSelected: (String? val) {
                                    cont.updateCarYear(widget.index, val!);
                                  },
                                  options: years,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      gapH10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SmartDropdownWithObjects<CarColor>(
                            rowWidth: smallRowWidth,
                            fieldWidth: smallTextFieldWidth,
                            controller: colorController,
                            options: cont.colors,
                            text: 'color'.tr,
                            hint: '${'search'.tr}...',
                            itemLabel: (color) => color.name ?? '',
                            onSelected: (color) {
                              cont.updateCarColor(widget.index, color);
                            },
                          ),

                          SizedBox(
                            width: smallRowWidth,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('rating'.tr),
                                CustomDropdownMenu(
                                  width: smallTextFieldWidth,
                                  controller: ratingController,
                                  onSelected: (String? val) {
                                    cont.updateCarRating(widget.index, val!);
                                  },
                                  options: carRatings,
                                ),
                              ],
                            ),
                          ),
                          DialogTextField(
                            textEditingController: odometerController,
                            text: 'odometer'.tr,
                            rowWidth: smallRowWidth,
                            textFieldWidth: smallTextFieldWidth,
                            validationFunc: (val) {},
                            onChangedFunc: (val) {
                              cont.updateCarOdometer(widget.index, val);
                            },
                          ),
                        ],
                      ),
                      gapH10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SmartDropdownWithObjects<CarTechnician>(
                            rowWidth: smallRowWidth,
                            fieldWidth: smallTextFieldWidth,
                            controller: technicianController,
                            options: cont.technicians,
                            text: 'technician'.tr,
                            hint: '${'search'.tr}...',
                            itemLabel: (t) => t.name ?? '',
                            onSelected: (t) {
                              cont.updateCarTechnician(widget.index, t);
                            },
                          ),
                          SizedBox(width: smallRowWidth),
                          SizedBox(width: smallRowWidth),
                        ],
                      ),
                      gapH10,
                    ],
                  );
                },
              ),
              gapH10,
              TextField(
                controller: commentController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'comment.....',
                  hintStyle: const TextStyle(
                    fontStyle: FontStyle.italic,
                    color: Colors.grey,
                  ),
                  contentPadding: const EdgeInsets.all(16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide(
                      color: Primary.primary.withAlpha((0.2 * 255).toInt()),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide(
                      color: Primary.primary.withAlpha((0.2 * 255).toInt()),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide(
                      width: 1,
                      color: Primary.primary.withAlpha((0.4 * 255).toInt()),
                    ),
                  ),
                ),
                onChanged: (val) {
                  cont.updateCarComment(widget.index, val);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class MobileAddNewClient extends StatefulWidget {
  const MobileAddNewClient({super.key});

  @override
  State<MobileAddNewClient> createState() => _MobileAddNewClientState();
}

class _MobileAddNewClientState extends State<MobileAddNewClient> {
  final HomeController homeController = Get.find();
  List tabsList = [
    // 'contacts_addresses',
    // 'sales',
    // 'internal_note',
    'settings',
  ];

  final _formKey = GlobalKey<FormState>();
  final clientNameKey = GlobalKey();
  final clientNumberKey = GlobalKey();
  final ScrollController _scrollController = ScrollController();
  final taxNumberKey = GlobalKey();
  final phoneKey = GlobalKey();
  final mobileKey = GlobalKey();
  void _scrollToFirstInvalidField() {
    List<GlobalKey> fieldKeys = [
      clientNumberKey,
      clientNameKey,
      taxNumberKey,
      phoneKey,
      mobileKey,
    ];

    for (var key in fieldKeys) {
      final context = key.currentContext;
      if (context != null) {
        final FormFieldState<dynamic>? field =
        key.currentState as FormFieldState?;
        if (field != null && field.hasError) {
          Scrollable.ensureVisible(
            context,
            duration: Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
          break;
        }
      }
    }
  }

  void _validateAndScroll() {
    Future.delayed(Duration(milliseconds: 100), () {
      _scrollToFirstInvalidField();
    });
  }

  @override
  void initState() {
    clientController.selectedClientType = 1;
    clientController.fetchClientCreationData();
    clientController.getCountriesFromBack();
    super.initState();
  }

  ClientController clientController = Get.find();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ClientController>(
      builder: (clientCont) {
        return !clientCont.isCreationDataLoading
            ? Container(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.03,
          ),
          // height: MediaQuery.of(context).size.height * 0.8,
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PageTitle(text: 'create_new_client'.tr),
                  // gapH32,
                  // const AddPhotoCircle(),
                  gapH32,
                  ReusableRadioBtns(
                    isRow: true,
                    groupVal: clientCont.selectedClientType,
                    title1: 'individual'.tr,
                    title2: 'company'.tr,
                    func: (value) {
                      clientCont.selectedClientType = value!;
                    },
                    width1: MediaQuery.of(context).size.width * 0.45,
                    width2: MediaQuery.of(context).size.width * 0.45,
                  ),
                  gapH16,
                  DialogTextField(
                    globalKey: clientNumberKey,
                    textEditingController:
                    clientCont.clientNumberController,
                    text: '${'client_code'.tr}*',
                    rowWidth: MediaQuery.of(context).size.width * 0.9,
                    textFieldWidth:
                    MediaQuery.of(context).size.width * 0.55,
                    validationFunc: (value) {
                      if (value.isEmpty) {
                        return 'required_field'.tr;
                      }
                      return null;
                    },
                  ),
                  gapH16,
                  DialogTextField(
                    globalKey: clientNameKey,
                    textEditingController:
                    clientCont.clientNameController,
                    text: '${'client_name'.tr}*',
                    rowWidth: MediaQuery.of(context).size.width * 0.9,
                    textFieldWidth:
                    MediaQuery.of(context).size.width * 0.55,
                    validationFunc: (value) {
                      if (value.isEmpty) {
                        return 'required_field'.tr;
                      }
                      return null;
                    },
                  ),

                  gapH10,
                  DialogTextField(
                    textEditingController: clientCont.referenceController,
                    text: 'reference'.tr,
                    rowWidth: MediaQuery.of(context).size.width * 0.9,
                    textFieldWidth:
                    MediaQuery.of(context).size.width * 0.55,
                    validationFunc: (val) {},
                  ),

                  gapH10,
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.9,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('title'.tr),
                        CustomDropdownMenu(
                          hint: 'Doctor, Miss, Mister',
                          width: MediaQuery.of(context).size.width * 0.55,
                          controller: clientCont.titleController,
                          onSelected: (String? val) {
                            clientCont.selectedTitle = val!;
                          },
                          options: titles,
                        ),
                      ],
                    ),
                  ),
                  gapH10,
                  DialogTextField(
                    textEditingController:
                    clientCont.jobPositionController,
                    text: 'job_position'.tr,
                    hint: 'Sales Director,Sales...',
                    rowWidth: MediaQuery.of(context).size.width * 0.9,
                    textFieldWidth:
                    MediaQuery.of(context).size.width * 0.55,
                    validationFunc: (val) {},
                  ),
                  gapH10,
                  DialogTextField(
                    globalKey: taxNumberKey,
                    textEditingController: clientCont.taxNumberController,
                    textFieldWidth:
                    MediaQuery.of(context).size.width * 0.55,
                    rowWidth: MediaQuery.of(context).size.width * 0.9,
                    validationFunc: (val) {
                      if (clientCont.selectedClientType == 2 &&
                          val.isEmpty) {
                        return 'required_field'.tr;
                      }
                      return null;
                    },
                    text: 'tax_number'.tr,
                  ),
                  gapH10,
                  CustomPhoneTextField(
                    globalKey: phoneKey,
                    textEditingController: clientCont.phoneController,
                    text: 'phone'.tr,
                    rowWidth: MediaQuery.of(context).size.width * 0.9,
                    textFieldWidth:
                    MediaQuery.of(context).size.width * 0.55,
                    validationFunc: (val) {
                      if (val!.isNotEmpty && val.length < 6) {
                        return '6_digits'.tr;
                      }
                      return null;
                    },
                    onCodeSelected: (value) {
                      clientCont.selectedPhoneCode = value;
                    },
                    onChangedFunc: (value) {},
                  ),
                  gapH10,
                  CustomPhoneTextField(
                    globalKey: mobileKey,
                    textEditingController: clientCont.mobileController,
                    text: 'mobile'.tr,
                    rowWidth: MediaQuery.of(context).size.width * 0.9,
                    textFieldWidth:
                    MediaQuery.of(context).size.width * 0.55,
                    validationFunc: (val) {
                      if (val!.isNotEmpty && val.length < 6) {
                        return '6_digits'.tr;
                      }
                      return null;
                    },
                    onCodeSelected: (value) {
                      clientCont.selectedMobileCode = value;
                    },
                    onChangedFunc: (value) {},
                  ),
                  gapH10,
                  DialogTextField(
                    textEditingController: clientCont.emailController,
                    text: 'email'.tr,
                    hint: 'example@gmail.com',
                    rowWidth: MediaQuery.of(context).size.width * 0.9,
                    textFieldWidth:
                    MediaQuery.of(context).size.width * 0.55,
                    validationFunc: emailValidator,
                  ),
                  gapH10,
                  DialogTextField(
                    textEditingController: clientCont.websiteController,
                    text: 'website'.tr,
                    hint: 'www.example.com',
                    rowWidth: MediaQuery.of(context).size.width * 0.9,
                    textFieldWidth:
                    MediaQuery.of(context).size.width * 0.55,
                    validationFunc: (String value) {},
                  ),
                  gapH10,
                  DialogTextField(
                    textEditingController: clientCont.floorBldgController,
                    text: 'floor_bldg'.tr,
                    rowWidth: MediaQuery.of(context).size.width * 0.9,
                    textFieldWidth:
                    MediaQuery.of(context).size.width * 0.55,
                    validationFunc: (val) {},
                  ),
                  gapH10,
                  DialogTextField(
                    textEditingController: clientCont.streetController,
                    text: 'street'.tr,
                    rowWidth: MediaQuery.of(context).size.width * 0.9,
                    textFieldWidth:
                    MediaQuery.of(context).size.width * 0.55,
                    validationFunc: (val) {},
                  ),
                  gapH10,
                  clientCont.isCountriesFetched
                      ? SizedBox(
                    width: MediaQuery.of(context).size.width * 0.9,
                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Text('country'.tr),
                        CustomDropdownMenu(
                          width:
                          MediaQuery.of(context).size.width *
                              0.55,
                          controller: clientCont.countryController,
                          onSelected: (String? val) {
                            clientCont.selectedCountry = val!;
                            clientCont.getCitiesFromBack(val);
                          },
                          options: clientCont.countriesNamesList,
                        ),
                      ],
                    ),
                  )
                      : loading(),
                  gapH10,
                  clientCont.isCitiesFetched
                      ? SizedBox(
                    width: MediaQuery.of(context).size.width * 0.9,
                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Text('city'.tr),
                        CustomDropdownMenu(
                          width:
                          MediaQuery.of(context).size.width *
                              0.55,
                          controller: clientCont.cityController,
                          onSelected: (String? val) {
                            clientCont.cityController.text = val!;
                            clientCont.selectedCity = val;
                          },
                          options: clientCont.citiesNamesList,
                        ),
                      ],
                    ),
                  )
                      : loading(),
                  gapH40,
                  Wrap(
                    spacing: 0.0,
                    direction: Axis.horizontal,
                    children: tabsList
                        .map(
                          (element) => ReusableBuildTabChipItem(
                        name: element,
                        index: tabsList.indexOf(element),
                        function: () {
                          clientCont.setSelectedTabIndex(
                            tabsList.indexOf(element),
                          );
                        },
                        isClicked:
                        clientCont.selectedTabIndex ==
                            tabsList.indexOf(element),
                      ),
                    )
                        .toList(),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal:
                      MediaQuery.of(context).size.width * 0.01,
                      vertical: 25,
                    ),
                    height: 300,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(6),
                        bottomRight: Radius.circular(6),
                      ),
                      color: Colors.white,
                    ),
                    child: Column(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: MediaQuery.of(context).size.width,
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('granted_discount'.tr),
                                  SizedBox(
                                    width:
                                    MediaQuery.of(
                                      context,
                                    ).size.width *
                                        0.55,
                                    child: TextFormField(
                                      // textAlign: TextAlign.center,
                                      decoration: InputDecoration(
                                        contentPadding:
                                        const EdgeInsets.fromLTRB(
                                          20,
                                          0,
                                          25,
                                          10,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Primary.primary
                                                .withAlpha(
                                              (0.2 * 255).toInt(),
                                            ),
                                            width: 1,
                                          ),
                                          borderRadius:
                                          const BorderRadius.all(
                                            Radius.circular(9),
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Primary.primary
                                                .withAlpha(
                                              (0.4 * 255).toInt(),
                                            ),
                                            width: 2,
                                          ),
                                          borderRadius:
                                          const BorderRadius.all(
                                            Radius.circular(9),
                                          ),
                                        ),
                                        errorStyle: const TextStyle(
                                          fontSize: 10.0,
                                        ),
                                        focusedErrorBorder:
                                        const OutlineInputBorder(
                                          borderRadius:
                                          BorderRadius.all(
                                            Radius.circular(9),
                                          ),
                                          borderSide: BorderSide(
                                            width: 1,
                                            color: Colors.red,
                                          ),
                                        ),
                                      ),
                                      controller: clientCont
                                          .grantedDiscountController,
                                      keyboardType:
                                      const TextInputType.numberWithOptions(
                                        decimal: false,
                                        signed: true,
                                      ),
                                      inputFormatters: <TextInputFormatter>[
                                        FilteringTextInputFormatter.allow(
                                          RegExp('[0-9.]'),
                                        ),
                                        // NumberFormatter(),
                                        // WhitelistingTextInputFormatter.digitsOnly
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // ReusableInputNumberField(
                            //   controller:
                            //       grantedDiscountController,
                            //   textFieldWidth:
                            //       MediaQuery.of(context)
                            //               .size
                            //               .width *
                            //           0.55,
                            //   rowWidth: MediaQuery.of(context)
                            //       .size
                            //       .width,
                            //   onChangedFunc: (val) {},
                            //   validationFunc: (value) {},
                            //   text:'granted_discount'.tr,
                            // ),
                            gapH20,
                            Row(
                              children: [
                                Expanded(
                                  child: ListTile(
                                    title: Text(
                                      'show_in_POS'.tr,
                                      style: const TextStyle(
                                        fontSize: 12,
                                      ),
                                    ),
                                    leading: Obx(() => Checkbox(
                                      value: clientCont.isActiveInPosChecked.value,
                                      onChanged: (value) {
                                        clientCont.isActiveInPosChecked.value = value!;
                                      },
                                    )),
                                  ),
                                ),
                              ],
                            ),
                            gapH20,
                            Row(
                              children: [
                                Expanded(
                                  child: ListTile(
                                    title: Text(
                                      'blocked'.tr,
                                      style: const TextStyle(
                                        fontSize: 12,
                                      ),
                                    ),
                                    leading: Obx(() => Checkbox(
                                      value: clientCont.isBlockedChecked.value,
                                      onChanged: (value) {
                                        clientCont.isBlockedChecked.value = value!;
                                      },
                                    )),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () {
                                clientCont.resetValues();
                              },
                              child: Text(
                                'discard'.tr,
                                style: TextStyle(
                                  decoration: TextDecoration.underline,
                                  color: Primary.primary,
                                ),
                              ),
                            ),
                            gapW24,
                            ReusableButtonWithColor(
                              btnText: 'save'.tr,
                              onTapFunction: () async {
                                if (!_formKey.currentState!.validate()) {
                                  _validateAndScroll();
                                } else {
                                  var res = await storeClient(
                                    clientCont.referenceController.text,
                                    clientCont.isActiveInPosChecked.value
                                        ? '1'
                                        : '0',
                                    clientCont
                                        .grantedDiscountController
                                        .text,
                                    clientCont.isBlockedChecked.value
                                        ? '1'
                                        : '0',
                                    clientCont.selectedClientType == 1
                                        ? 'individual'
                                        : 'company',
                                    clientCont.clientNameController.text,
                                    clientCont
                                        .clientNumberController
                                        .text ==
                                        clientCont.copyOfClientNumber
                                        ? ''
                                        : clientCont
                                        .clientNumberController
                                        .text,
                                    clientCont.selectedCountry,
                                    clientCont.selectedCity,
                                    '',
                                    '',
                                    clientCont.streetController.text,
                                    clientCont.floorBldgController.text,
                                    clientCont.jobPositionController.text,
                                    clientCont.selectedPhoneCode.isEmpty
                                        ? '+961'
                                        : clientCont.selectedPhoneCode,
                                    clientCont.phoneController.text,
                                    clientCont.selectedMobileCode.isEmpty
                                        ? '+961'
                                        : clientCont.selectedMobileCode,
                                    clientCont.mobileController.text,
                                    clientCont.emailController.text,
                                    clientCont.titleController.text,
                                    '',
                                    clientCont.taxNumberController.text,
                                    clientCont.websiteController.text,
                                    '',
                                    '',
                                    '',
                                    '',
                                    '',
                                    '',
                                    '',
                                    '',
                                    '',
                                    '',
                                    '',
                                    '',
                                    clientController.selectedSalesPerson==null?'': clientController.selectedSalesPerson!.id
                                        .toString(),
                                    clientCont.paymentTerm,
                                    clientCont.selectedPriceListId,
                                    clientCont
                                        .internalNoteController
                                        .text,
                                    '',
                                    clientController.contactsAndAddressesList,
                                    clientController.carsList,
                                  );
                                  if (res['success'] == true) {
                                    CommonWidgets.snackBar(
                                      'Success',
                                      res['message'],
                                    );
                                    clientCont.selectedTabIndex = 0;
                                    clientCont.getAllClientsFromBack();
                                    homeController.selectedTab.value =
                                    'clients';
                                  } else {
                                    CommonWidgets.snackBar(
                                      'error',
                                      res['message'],
                                    );
                                  }
                                }
                              },
                              width: 100,
                              height: 35,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        )
            : loading();
      },
    );
  }
}

class CountryTextField extends StatefulWidget {
  const CountryTextField({
    super.key,
    required this.onChangedFunc,
    required this.validationFunc,
    required this.text,
    required this.rowWidth,
    required this.textFieldWidth,
    required this.textEditingController,
    this.hint = '',
    required this.onCodeSelected,
  });
  final Function onChangedFunc;
  final Function validationFunc;
  final Function onCodeSelected;
  final String text;
  final String hint;
  final double rowWidth;
  final double textFieldWidth;
  final TextEditingController textEditingController;

  @override
  State<CountryTextField> createState() => _CountryTextFieldState();
}

class _CountryTextFieldState extends State<CountryTextField> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.rowWidth,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(widget.text),
          SizedBox(
            width: widget.textFieldWidth,
            child: TextFormField(
              cursorColor: Colors.black,
              controller: widget.textEditingController,
              decoration: InputDecoration(
                hintText: widget.hint,
                hintStyle: const TextStyle(
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
                contentPadding: const EdgeInsets.fromLTRB(10, 0, 25, 5),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Primary.primary.withAlpha((0.2 * 255).toInt()),
                    width: 1,
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(9)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Primary.primary.withAlpha((0.4 * 255).toInt()),
                    width: 2,
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(9)),
                ),
                errorStyle: const TextStyle(fontSize: 10.0),
                focusedErrorBorder: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(9)),
                  borderSide: BorderSide(width: 1, color: Colors.red),
                ),
              ),
              onTap: () {
                showCountryPicker(
                  context: context,
                  // showPhoneCode: true, // optional. Shows phone code before the country name.
                  onSelect: (country) {},
                );
                // widget.onChangedFunc(value);
              },
              onChanged: (value) => widget.onChangedFunc(value),
            ),
          ),
        ],
      ),
    );
  }
}


class DialogTextField extends StatelessWidget {
  const DialogTextField({
    super.key,

    this.onChangedFunc,
    required this.validationFunc,
    required this.text,
    required this.rowWidth,
    required this.textFieldWidth,
    required this.textEditingController,
    this.hint = '',
    this.isPassword = false,
    this.globalKey,
    this.read = false,
  });
  final Function(String)? onChangedFunc;
  final Function validationFunc;
  final String text;
  final String hint;
  final double rowWidth;
  final double textFieldWidth;
  final TextEditingController textEditingController;
  final bool isPassword;
  final GlobalKey? globalKey;
  final bool read;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: rowWidth,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(width: rowWidth - textFieldWidth, child: Text(text)),
          SizedBox(
            width: textFieldWidth,
            child: TextFormField(
              key: globalKey,
              readOnly: read,
              obscureText: isPassword,
              controller: textEditingController,
              validator: (value) {
                return validationFunc(value);
              },
              onChanged: (value) => onChangedFunc!(value),
            ),
          ),
        ],
      ),
    );
  }
}
