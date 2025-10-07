import 'dart:convert';

ValidateLoginModel validateLoginModelFromJson(String str) =>
    ValidateLoginModel.fromJson(json.decode(str));

String validateLoginModelToJson(ValidateLoginModel data) => json.encode(data.toJson());

class ValidateLoginModel {
  final String? status;
  final String? message;
  final String? data;

  ValidateLoginModel({
    this.status,
    this.message,
    this.data,
  });

  factory ValidateLoginModel.fromJson(Map<String, dynamic> json) => ValidateLoginModel(
        status: json["status"],
        message: json["message"],
        data: json["data"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data,
      };
}
