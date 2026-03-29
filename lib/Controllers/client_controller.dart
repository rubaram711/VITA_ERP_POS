import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:vita_pos/Models/Client/client_model.dart';
import '../../Backend/ClientsBackend/get_clients.dart';
import '../../Screens/Clients/customers_dialog.dart';
import '../Backend/ClientsBackend/get_client_create_info.dart';
import '../Backend/GarageBackend/BrandsBackend/get_all_brand.dart';
import '../Backend/GarageBackend/ColorsBackend/get_all_colors.dart';
import '../Backend/GarageBackend/ModelsBackend/get_all_model.dart';
import '../Backend/GarageBackend/TechniciansBackend/get_all_technician.dart';
import '../Backend/get_cities_of_a_specified_country.dart';
import '../Backend/get_countries.dart';
import '../Backend/get_prices_lists.dart';
import '../Backend/get_sales_persons.dart';
import '../Models/Client/Car/brand.dart';
import '../Models/Client/Car/cars_in_client.dart';
import '../Models/Client/Car/color.dart';
import '../Models/Client/Car/model.dart';
import '../Models/Client/Car/technician.dart';
import '../Models/Client/addresses.dart';
import '../Models/Client/creation_client_data_model.dart';
import '../Models/Orders/order_model.dart';
import '../Models/PriceListModel/pricelist_model.dart';
import 'auth_controller.dart';

class ClientController extends GetxController {
  Cars? selectedCustomerCar;


  String selectedCustomerId = '-1';
  String selectedCustomerIdWithOk = '-1';
  ClientModel? selectedCustomerObject;
String selectedCarId='';


  List<ClientModel> customersList = [];

  bool isClientsFetched = false;
  bool isLoadingMore = false;

  int currentPage = 1;
  bool hasMore = true;
  Future<void> getAllClientsFromBack({bool refresh = true}) async {
    if (refresh) {
      currentPage = 1;
      hasMore = true;
      customersList.clear();
      isClientsFetched = false;
    }

    if (!hasMore) return;

    final List<ClientModel> result = await getAllClients(
      search: searchInCustomersController.text,
      currentPage: currentPage,
    );

    if (result.isEmpty) {
      hasMore = false;
    } else {
      customersList.addAll(result);
      currentPage++;
    }

    isClientsFetched = true;
    update();
  }

  Future<void> loadMoreClients() async {
    if (isLoadingMore || !hasMore) return;

    isLoadingMore = true;
    update();

    await getAllClientsFromBack(refresh: false);

    isLoadingMore = false;
    update();
  }

  setSelectedCustomerId(String newValue) {
    selectedCustomerId = newValue;
    update();
  }

  setSelectedCustomerIdWithOk() {
    selectedCustomerIdWithOk = selectedCustomerId;
    update();
  }

  setSelectedCustomerObject(ClientModel? newVal) {
    selectedCustomerObject = newVal;
    // productController.setTotalDiscountAsPercent(double.parse('${newVal['grantedDiscount']??newVal['granted_discount']??'0'}'));
    // productController.calculateSummary();
    update();
  }

  resetAll() {
    selectedCustomerId = '-1';
    selectedCustomerIdWithOk = '-1';
    selectedCustomerObject = null;
    update();
  }

  setSelectedClientOrderInfo(Order order) {
    if (order.client!.isCashCustomer??false) {
      selectedCustomerId = '${order.client!.id}';
      selectedCustomerIdWithOk = '${order.client!.id}';
      selectedCustomerObject = order.client;
      if(order.car!=null){
        selectedCarId='${order.car!.id}';
        selectedCustomerCar=order.car;
        selectedCarBeforeOK=order.car;
      }
    }
  }



  //sales person
  // List salesPersonList = [];
  // List<String> salesPersonListNames = [];
  // List salesPersonListId = [];
  // String salesPersonName = '';
  // int salesPersonId = 0;
  // String selectedSalesPerson = '';
  // int selectedSalesPersonId = 0;
  List<Salesperson> salesPersonList = [];
  Salesperson? selectedSalesPerson;
  TextEditingController salesPersonController = TextEditingController();

  getAllUsersSalesPersonFromBack() async {
    salesPersonList = [];
    // salesPersonListNames = [];
    // salesPersonName = '';
    // salesPersonId = 0;
    // update();
    var p = await getAllUsersSalesPerson();
    if (p.isNotEmpty) {
      salesPersonList = p.map((e) => Salesperson.fromJson(e)).toList();
      // for (var salesPerson in salesPersonList) {
      //   salesPersonName = salesPerson['name'];
      //   salesPersonId = salesPerson['id'];
      //   salesPersonListNames.add(salesPersonName);
      //   salesPersonListId.add(salesPersonId);
      // }
      selectedSalesPerson = salesPersonList[0];
      salesPersonController.text = salesPersonList[0].name!;
    }
    update();
  }

  setSelectedSalesPerson(Salesperson salesperson) {
    selectedSalesPerson = salesperson;
    update();
  }

  //cars
  List<Cars> carsListForSelectedCustomer = [];
  setSelectedCustomerCarsList(List<Cars> list) {
    carsListForSelectedCustomer = list;
    update();
  }

  Cars? selectedCarBeforeOK;

  setSelectedCustomerCarBeforeOk(Cars val) {
    selectedCarBeforeOK = val;
    update();
  }
  setSelectedCustomerCar(Cars val) {
    selectedCarId='${val.id}';
    selectedCustomerCar = val;
    update();
  }

  List<Cars> carsList = [];

  removeFromCarsListList(int index){
    carsList.removeAt(index);
    update();
  }

  addNewCar() {
    carsList.add(
      Cars(
        plateNumber: '',
        chassisNumber: '',
        year: '',
        rating: '',
        odometer: 0,
        comment: '',
        carFax: '',
      ),
    );
    update();
  }



  void updateCarTechnician(
      int index,
      CarTechnician technician,
      ) {
    carsList[index].carTechnicianId = technician.id;
    carsList[index].techName = technician.name;
    update();
  }

  void updateCarColor(
      int index,
      CarColor color,
      ) {
    carsList[index].carColorId = color.id;
    carsList[index].colorName = color.name;
    update();
  }


  void updateCarBrand(
      int index,
      CarBrand brand,
      ) {
    carsList[index].carBrandId = brand.id;
    carsList[index].brandName = brand.name;

    // reset model if brand changed
    carsList[index].carModelId = null;
    carsList[index].modelName = null;

    update();
  }

  void updateCarModel(
      int index,
      CarModels? model,
      ) {
    if(model==null){
      carsList[index].carModelId =null;
      carsList[index].modelName = null;
    }else{
      carsList[index].carModelId = model.id;
      carsList[index].modelName = model.name;}
    update();
  }

  void updateCarOdometer(int index, String val) {
    carsList[index].odometer = int.tryParse(val);
  }

  void updateCarYear(int index, String val) {
    carsList[index].year = val;
  }

  void updateCarRating(int index, String val) {
    carsList[index].rating = val;
  }

  void updateCarComment(int index, String val) {
    carsList[index].comment = val;
  }

  void updateCarRegistration(int index, String newVal) {
    carsList[index].plateNumber = newVal;
  }

  void updateCarChassisNo(int index, String newVal) {
    carsList[index].chassisNumber = newVal;
  }

  void updateCarFax(int index, String newVal) {
    carsList[index].carFax = newVal;
  }


  TextEditingController clientNameController = TextEditingController();
  TextEditingController referenceController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController floorBldgController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController streetController = TextEditingController();
  TextEditingController jobPositionController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController taxNumberController = TextEditingController();
  TextEditingController websiteController = TextEditingController();
  TextEditingController internalNoteController = TextEditingController();
  TextEditingController grantedDiscountController = TextEditingController();
  TextEditingController clientNumberController = TextEditingController();
  TextEditingController priceListController = TextEditingController();
  String countryValue = "";
  String stateValue = "";
  String cityValue = "";
  String paymentTerm = '',
      selectedPriceListId = '',
      selectedCountry = '',
      selectedCity = '';
  String selectedPhoneCode = '', selectedMobileCode = '';
  int selectedClientType = 1;
  String copyOfClientNumber = '';
  String selectedTitle = '';

  ClientCreationData? creationData;
  bool isCreationDataLoading = false;
  Future<void> fetchClientCreationData() async {
    isCreationDataLoading = true;

    final res = await getFieldsForCreateClient();

    if (res['success']) {
      creationData = ClientCreationData.fromJson(res['data']);
    }
      clientNumberController.text = creationData!.clientNumber??'';
      copyOfClientNumber = creationData!.clientNumber??'';

    isCreationDataLoading = false;
    getPriceListsFromBackend();
    update();
  }
  List<PricelistModel> pricelistsList=[];
  bool isPricesListsFetched=false;

  getPriceListsFromBackend()async{
    pricelistsList=[];
    var res =await getPricesLists();
    pricelistsList=res;
    isPricesListsFetched=true;
    update();
  }
  var isActiveInPosChecked = false.obs;

  setIsActiveInPosChecked(bool val){
    isActiveInPosChecked.value =val;
  }

  var isBlockedChecked = false.obs;
  setIsBlockedCheckedChecked(bool val){
    isBlockedChecked.value =val;
  }
  resetValues() {
    clientNumberController.text=copyOfClientNumber;
    priceListController.clear();
    // selectedClientType = 1;
    selectedPhoneCode = '';
    selectedMobileCode = '';
    paymentTerm = '';
    selectedPriceListId = '';
    selectedCountry = '';
    grantedDiscountController.clear();
    clientNameController.clear();
    referenceController.clear();
    internalNoteController.clear();
    websiteController.clear();
    phoneController.clear();
    floorBldgController.clear();
    titleController.clear();
    mobileController.clear();
    taxNumberController.clear();
    cityController.clear();
    countryController.clear();
    selectedCountry = '';
    selectedCity = '';
    emailController.clear();
    jobPositionController.clear();
    streetController.clear();
    isBlockedChecked.value = false;
    isActiveInPosChecked.value = false;
    grantedDiscountController.clear();
    carsList.clear();
    customersList.clear();
    // selectedPhoneCode='+961';
    // selectedMobileCode='+961';
  }

  List tabsList = ['settings', 'contacts_and_addresses', 'sales', 'accounting'];
  AuthController authController=Get.find();
  setTabsList() async {
    bool isItGarage = authController.isHasGarage;
    if (isItGarage && !tabsList.contains('cars')) {
      tabsList.add('cars');
    }
  }


  int selectedTabIndex = 0;
  setSelectedTabIndex(int val) {
    selectedTabIndex = val;
    update();
  }


  List<String> countriesNamesList = [];
  bool isCountriesFetched = false;
  List<String> citiesNamesList = [];
  bool isCitiesFetched = true;
  getCountriesFromBack() async {
    var p = await getCountries();

    for (var c in p) {
      countriesNamesList.add('${c['country']}');
    }
    isCountriesFetched = true;
    update();
  }

  getCitiesFromBack(String country) async {
    isCitiesFetched = false;
    citiesNamesList = [];
    var p = await getCitiesOfASpecifiedCountry(country);
    for (var c in p) {
      citiesNamesList.add(c);
    }
    isCitiesFetched = true;
    update();
  }


  List<ContactAndAddresses> contactsAndAddressesList = [];
  addToContactsList(ContactAndAddresses newMap) {
    contactsAndAddressesList.add(newMap);
    update();
  }

  removeFromContactsList(int index){
    contactsAndAddressesList.removeAt(index);
    update();
  }
  void updateContactType(int index, int newVal) {
    contactsAndAddressesList[index].type = newVal;
    update();
  }

  void updateContactName(int index, String newVal) {
    contactsAndAddressesList[index].name = newVal;
    update();
  }


  updateContactTitle(int index, String newVal) {
    contactsAndAddressesList[index].title = newVal;
    update();
  }

  void updateContactJobPosition(int index, String newVal) {
    contactsAndAddressesList[index].jobPosition = newVal;
    update();
  }

  void updateContactDeliveryAddress(int index, String newVal) {
    contactsAndAddressesList[index].deliveryAddress = newVal;
    update();
  }


  updateContactPhoneCode(int index, String newVal) {
    contactsAndAddressesList[index].phoneCode = newVal;
  }

  updateContactPhoneNumber(int index, String newVal) {
    contactsAndAddressesList[index].phoneNumber = newVal;
  }

  updateContactExtension(int index, int newVal) {
    contactsAndAddressesList[index].extension = newVal;
  }

  updateContactMobileCode(int index, String newVal) {
    contactsAndAddressesList[index].mobileCode = newVal;
  }

  updateContactMobileNumber(int index, String newVal) {
    contactsAndAddressesList[index].mobileNumber = newVal;
  }

  updateContactEmail(int index, String newVal) {
    contactsAndAddressesList[index].email = newVal;
  }

  updateContactNote(int index, String newVal) {
    contactsAndAddressesList[index].note = newVal;
  }

  updateContactInternalNote(int index, String newVal) {
    contactsAndAddressesList[index].internalNote = newVal;
  }


  List<CarTechnician> technicians = [];
  List<CarColor> colors = [];
  List<CarBrand> brands = [];
  List<CarModels> models = [];


  List<String> carsBrandsMapsToModelsIds = [];
  bool isAttributesFetched = false;
  bool isModelsFetched = false;
  // List carModels = [];
  Future<void> getAllCarsAttributesFromBack() async {
    isAttributesFetched = false;
    isModelsFetched = false;
    // update();

    try {
      final results = await Future.wait([
        getAllBrands(''),
        getAllColors(''),
        getAllModels(''),
        getAllTechnicians(''),
      ]);

      final brandsRes = results[0];
      final colorsRes = results[1];
      final modelsRes = results[2];
      final techniciansRes = results[3];

      brands = brandsRes
          .map<CarBrand>((e) => CarBrand.fromJson(e))
          .toList();

      colors = colorsRes
          .map<CarColor>((e) => CarColor.fromJson(e))
          .toList();

      models = modelsRes
          .map<CarModels>((e) => CarModels.fromJson(e))
          .toList();

      technicians = techniciansRes
          .map<CarTechnician>((e) => CarTechnician.fromJson(e))
          .toList();

      isModelsFetched = true;
      isAttributesFetched = true;
    } catch (e) {
      debugPrint('Error loading car attributes: $e');
    }

    update();
  }

  List<String> extractNames(List<dynamic>? data) =>
      data?.map((e) => e['name'] as String).toList() ?? [];

  List<String> extractIds(List<dynamic>? data) =>
      data?.map((e) => '${e['id']}').toList() ?? [];

  // List<String> extractModelsIdsWithCondition(String conditionVal) => carModels
  //     .where((e) => '${e['car_brand_id']}' == conditionVal)
  //     .map((e) => '${e['id']}')
  //     .toList();


  List<CarModels> getModelsByBrand(int brandId) {
    isModelsFetched=false;
    update();
    var helper= models.where((m) => m.carBrandId == brandId).toList();
    isModelsFetched=true;
    update();
    return helper;
  }
}
