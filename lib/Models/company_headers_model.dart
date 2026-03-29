class CompanyHeaders {
  int? id;
  int? companyId;
  int? defaultQuotationCurrencyId;
  String? headerName;
  String? logo;
  String? fullCompanyName;
  String? address;
  String? mobileCode;
  String? mobileNumber;
  String? email;
  String? website;
  String? phoneCode;
  String? phoneNumber;
  String? trn;
  String? bankInfo;
  String? vat;
  bool? companySubjectToVat;
  String? localPayments;
  String? createdAt;
  String? updatedAt;

  CompanyHeaders(
      {this.id,
        this.companyId,
        this.defaultQuotationCurrencyId,
        this.headerName,
        this.logo,
        this.fullCompanyName,
        this.address,
        this.mobileCode,
        this.mobileNumber,
        this.email,
        this.website,
        this.phoneCode,
        this.phoneNumber,
        this.trn,
        this.bankInfo,
        this.vat,
        this.companySubjectToVat,
        this.localPayments,
        this.createdAt,
        this.updatedAt,
      });

  CompanyHeaders.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    defaultQuotationCurrencyId = json['default_quotation_currency_id'];
    headerName = json['header_name'];
    logo = json['logo'];
    fullCompanyName = json['full_company_name'];
    address = json['address'];
    mobileCode = json['mobile_code'];
    mobileNumber = json['mobile_number'];
    email = json['email'];
    website = json['website'];
    phoneCode = json['phone_code'];
    phoneNumber = json['phone_number'];
    trn = json['trn'];
    bankInfo = json['bank_info'];
    vat = json['vat'];
    companySubjectToVat = json['company_subject_to_vat'];
    localPayments = json['local_payments'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    data['default_quotation_currency_id'] = defaultQuotationCurrencyId;
    data['header_name'] = headerName;
    data['logo'] = logo;
    data['full_company_name'] = fullCompanyName;
    data['address'] = address;
    data['mobile_code'] = mobileCode;
    data['mobile_number'] = mobileNumber;
    data['email'] = email;
    data['website'] = website;
    data['phone_code'] = phoneCode;
    data['phone_number'] = phoneNumber;
    data['trn'] = trn;
    data['bank_info'] = bankInfo;
    data['vat'] = vat;
    data['company_subject_to_vat'] = companySubjectToVat;
    data['local_payments'] = localPayments;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}