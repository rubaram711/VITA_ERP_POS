class ContactAndAddresses {
  int? id;
  int? companyId;
  int? clientId;
  int? type;
  String? name;
  String? title;
  String? jobPosition;
  String? phoneCode;
  String? phoneNumber;
  int? extension;
  String? mobileCode;
  String? mobileNumber;
  String? email;
  String? deliveryAddress;
  String? note;
  String? internalNote;
  String? createdAt;
  String? updatedAt;

  ContactAndAddresses(
      {this.id,
        this.companyId,
        this.clientId,
        this.type,
        this.name,
        this.title,
        this.jobPosition,
        this.phoneCode,
        this.phoneNumber,
        this.extension,
        this.mobileCode,
        this.mobileNumber,
        this.email,
        this.deliveryAddress,
        this.note,
        this.internalNote,
        this.createdAt,
        this.updatedAt});

  ContactAndAddresses.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    clientId = json['client_id'];
    type = json['type'];
    name = json['name'];
    title = json['title'];
    jobPosition = json['job_position'];
    phoneCode = json['phone_code'];
    phoneNumber = json['phone_number'];
    extension = json['extension'];
    mobileCode = json['mobile_code'];
    mobileNumber = json['mobile_number'];
    email = json['email'];
    deliveryAddress = json['delivery_address'];
    note = json['note'];
    internalNote = json['internal_note'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    data['client_id'] = clientId;
    data['type'] = type;
    data['name'] = name;
    data['title'] = title;
    data['job_position'] = jobPosition;
    data['phone_code'] = phoneCode;
    data['phone_number'] = phoneNumber;
    data['extension'] = extension;
    data['mobile_code'] = mobileCode;
    data['mobile_number'] = mobileNumber;
    data['email'] = email;
    data['delivery_address'] = deliveryAddress;
    data['note'] = note;
    data['internal_note'] = internalNote;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }


  Map<String, dynamic> toFormDataMap() {
    return {
      'type': type,
      'name': name,
      'title': title,
      'job_position': jobPosition,
      'delivery_address': deliveryAddress,
      'phone_code': phoneCode,
      'phone_number': phoneNumber,
      'extension': extension,
      'mobile_code': mobileCode,
      'mobile_number': mobileNumber,
      'email': email,
      'note': note,
      'internal_note': internalNote,
    };
  }
}