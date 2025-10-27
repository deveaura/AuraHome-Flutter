import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/registration_data.dart';

part 'register_request_model.freezed.dart';
part 'register_request_model.g.dart';

@freezed
abstract class RegisterRequestModel with _$RegisterRequestModel {
  const factory RegisterRequestModel({
    required String fullName,
    required String email,
    required String schoolName,
    @JsonKey(name: "Gender") required String gender,
    required String mobileNumber,
    required String password,
    required String description,
  }) = _RegisterRequestModel;

  const RegisterRequestModel._();

  factory RegisterRequestModel.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestModelFromJson(json);

  factory RegisterRequestModel.fromEntity(RegistrationData params) {
    return RegisterRequestModel(
      fullName: params.fullName,
      email: params.email,
      schoolName: params.schoolName,
      gender: params.gender,
      mobileNumber: params.mobileNumber,
      password: params.password,
      description: params.description,
    );
  }

  FormData toFormData() => FormData.fromMap(toJson());
}
