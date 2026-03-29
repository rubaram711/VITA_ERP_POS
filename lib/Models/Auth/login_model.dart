

import 'package:vita_pos/Models/Auth/user_model.dart';

class LoginResponse {
  bool? success;
  String? message;
  AccountData? data;

  LoginResponse({this.success, this.message, this.data});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? AccountData.fromJson(json['data']) : null,
    );
  }
}

class AccountData {
  String? token;
  User? user;

  AccountData({this.token, this.user});

  AccountData.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['token'] = token;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}