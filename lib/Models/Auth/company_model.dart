class Company {
  int? id;
  String? name;
  String? email;
  String? phoneCode;
  String? phoneNumber;
  String? address;
  bool? isActive;
  bool? hasGarage;
  String? createdAt;
  String? updatedAt;
  String? exchangeRateMode;//MANUAL or AUTO

  Company(
      {this.id,
        this.name,
        this.email,
        this.phoneCode,
        this.phoneNumber,
        this.address,
        this.isActive,
        this.hasGarage,
        this.createdAt,
        this.updatedAt,
        this.exchangeRateMode
      });

  Company.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    phoneCode = json['phone_code'];
    phoneNumber = json['phone_number'];
    address = json['address'];
    isActive = json['is_active']==true || json['is_active']==1;
    hasGarage = json['has_garage']==true || json['has_garage']==1;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    exchangeRateMode = json['exchange_rate_mode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['phone_code'] = phoneCode;
    data['phone_number'] = phoneNumber;
    data['address'] = address;
    data['is_active'] = isActive;
    data['has_garage'] = hasGarage;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['exchange_rate_mode'] = exchangeRateMode;
    return data;
  }
}