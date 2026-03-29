class ClientCreationData {
  String? clientNumber;
  List<ClientCompanies>? clientCompanies;
  // List<Null>? salespeople;
  List<Taxes>? taxes;

  ClientCreationData(
      {this.clientNumber, this.clientCompanies, this.taxes});

  ClientCreationData.fromJson(Map<String, dynamic> json) {
    clientNumber = json['clientNumber'];
    if (json['clientCompanies'] != null) {
      clientCompanies = <ClientCompanies>[];
      json['clientCompanies'].forEach((v) {
        clientCompanies!.add(ClientCompanies.fromJson(v));
      });
    }
    // if (json['salespeople'] != null) {
    //   salespeople = <Null>[];
    //   json['salespeople'].forEach((v) {
    //     salespeople!.add(new Null.fromJson(v));
    //   });
    // }
    if (json['taxes'] != null) {
      taxes = <Taxes>[];
      json['taxes'].forEach((v) {
        taxes!.add(Taxes.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['clientNumber'] = clientNumber;
    if (clientCompanies != null) {
      data['clientCompanies'] =
          clientCompanies!.map((v) => v.toJson()).toList();
    }
    // if (this.salespeople != null) {
    //   data['salespeople'] = this.salespeople!.map((v) => v.toJson()).toList();
    // }
    if (taxes != null) {
      data['taxes'] = taxes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ClientCompanies {
  int? id;
  String? name;

  ClientCompanies({this.id, this.name});

  ClientCompanies.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    return data;
  }
}

class Taxes {
  int? id;
  String? name;

  Taxes({this.id, this.name});

  Taxes.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    return data;
  }
}