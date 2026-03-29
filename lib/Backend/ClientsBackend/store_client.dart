import 'package:dio/dio.dart' as dio;
import '../../Models/Client/Car/cars_in_client.dart';
import '../../Models/Client/addresses.dart';
import '../../const/urls.dart';
import '../../Services/dio_service.dart';

Future<dynamic> storeClient(
    String reference,
    String showOnPos,
    String grantedDiscount,
    String isBlocked,
    String clientType,
    String name,
    String clientNumber,
    String country,
    String city,
    String state,
    String zip,
    String street,
    String floorBldg,
    String jobPosition,
    String phoneCode,
    String phone,
    String mobileCode,
    String mobile,
    String email,
    String title,
    String tags,
    String taxId,
    String website,
    String addressType,
    String contactName,
    String countryContact,
    String cityContact,
    String stateContact,
    String zipContact,
    String streetContact,
    String phoneContactCode,
    String phoneContact,
    String mobileContactCode,
    String mobileContact,
    String emailContact,
    String salesperson,
    String paymentTerm,
    String pricelist,
    String internalNote,
    String clientCompany,
    List<ContactAndAddresses>? contactsAndAddressesList,
    List<Cars>? cars,
    ) async {
  final dio.Dio client = DioService().dio;

  var body = {
    "show_on_pos": showOnPos,
    "granted_discount": grantedDiscount,
    "is_blocked": isBlocked,
    "type": clientType,
    "name": name,
    "reference": reference,
    "client_number": clientNumber.isEmpty ? null : clientNumber,
    "phone_code": phoneCode,
    "phone_number": phone,
    "mobile_code": mobileCode,
    "mobile_number": mobile,
    "email": email,
    "title": title,
    "tags": tags,
    "tax_id": taxId.isEmpty ? null : taxId,
    "website": website,
    "address_type": addressType,
    // "contact_name": contactName,
    // "country_contact": countryContact,
    // "city_contact": cityContact,
    // "state_contact": stateContact,
    // "zip_contact": zipContact,
    // "street_contact": streetContact,
    // "phone_contact_code": phoneContactCode,
    // "phone_contact": phoneContact,
    // "mobile_contact_code": mobileContactCode,
    // "mobile_contact": mobileContact,
    // "email_contact": emailContact,
    "salesperson_id": (salesperson.isEmpty || salesperson == '0') ? null : salesperson,
    "payment_term_id": paymentTerm,
    "pricelist": pricelist,
    "internal_note": internalNote,
    "client_company": clientCompany,
  };

  if(country.isNotEmpty && country != 'none' ){body.addAll({'country':country});}
  if(city.isNotEmpty && city != 'none' ){body.addAll({'city':city});}
  if(street.isNotEmpty){body.addAll({'street':street});}
  if(floorBldg.isNotEmpty){body.addAll({'floor_and_building':floorBldg});}
  if(jobPosition.isNotEmpty){body.addAll({'job_position':jobPosition});}
  if(state.isNotEmpty){body.addAll({'state':state});}
  if(zip.isNotEmpty){body.addAll({'zip':zip});}
  dio.FormData formData = dio.FormData.fromMap(body);

  if(contactsAndAddressesList!=null){
  for (int i = 0; i < contactsAndAddressesList.length; i++) {
    final contact = contactsAndAddressesList[i];

    final map = contact.toFormDataMap();

    map.forEach((key, value) {
      if (value != null && value.toString().isNotEmpty) {
        formData.fields.add(
          MapEntry('addresses[$i][$key]', value.toString()),
        );
      }
    });
  }}

  if(cars!=null){appendCarsToFormData(formData, cars);}

  try {
    final dio.Response response = await client.post(
      kClientUrl,
      data: formData,
    );
    return response.data ?? {
      'success': false,
      'message': 'Something went wrong',
    };
  }on dio.DioException catch (e) {
    if (e.response != null && e.response?.data != null) {
      return  {
        'success': false,
        'message': e.response!.data['message'],
      };
    }
    return {
      'success': false,
      'message': 'Network error',
    };
  } catch (e) {
    return {
      'success': false,
      'message': 'Something went wrong',
    };
  }
}



void appendCarsToFormData(
    dio.FormData formData,
    List<Cars> cars,
    ) {
  for (int i = 0; i < cars.length; i++) {
    final car = cars[i];

    if (car.id != null) {
      formData.fields.add(
        MapEntry("cars[$i][id]", car.id.toString()),
      );
    }

    formData.fields.addAll([
      MapEntry("cars[$i][car_brand_id]", car.carBrandId?.toString() ?? ''),
      MapEntry("cars[$i][car_model_id]", car.carModelId?.toString() ?? ''),
      MapEntry("cars[$i][car_color_id]", car.carColorId?.toString() ?? ''),
      MapEntry("cars[$i][car_technician_id]", car.carTechnicianId?.toString() ?? ''),
      MapEntry("cars[$i][plate_number]", car.plateNumber ?? ''),
      MapEntry("cars[$i][chassis_number]", car.chassisNumber ?? ''),
      MapEntry("cars[$i][car_fax]", car.carFax ?? ''),
      MapEntry("cars[$i][year]", car.year ?? ''),
      MapEntry("cars[$i][rating]", car.rating ?? ''),
      MapEntry("cars[$i][odometer]", car.odometer?.toString() ?? ''),
      MapEntry("cars[$i][comment]", car.comment ?? ''),
    ]);
  }
}


