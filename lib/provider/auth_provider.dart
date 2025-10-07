import 'package:aayurveda/data/dataSource/repository/api_response.dart';
import 'package:aayurveda/data/model/login/login.dart';
import 'package:aayurveda/data/model/response/base/response_model.dart';
import 'package:flutter/material.dart';
import '../data/repository/auth_repo.dart';

class AuthProvider with ChangeNotifier {
  final AuthRepo authRepo;

  AuthProvider({required this.authRepo});

  /// Variables
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  bool isLoad = false;
  final _formKey = GlobalKey<FormState>();
  GlobalKey<FormState> get formKey => _formKey;
  String loginAsSelectedEmp = "";
  int loginAsIndicator = 0;
  int? loginAsCred;
  String? verifyOTP;
  List<String> otpValueList = [];

  ///Input controller
  TextEditingController clientCodeController = TextEditingController();

  /// models
  // GetLoginModel? _loginModel;
  ValidateLoginModel? validateLoginModel;

  ///Functions

  Future<ResponseModel> validateLogin(context) async {
    ResponseModel responseModel;
    notifyListeners();
    _isLoading = true;
    try {
      ApiResponse apiRegisterResponse = await authRepo.validateLogin({
        "username": clientCodeController.text,
        "password": clientCodeController.text,
      });

      if (apiRegisterResponse.response!.statusCode == 200) {
        responseModel = ResponseModel(true, 'Validate Successful',
            ValidateLoginModel.fromJson(apiRegisterResponse.response?.data ?? {}));
      } else {
        _isLoading = false;
        throw Error.safeToString("Validation Failed 2 ");
      }
    } catch (e) {
      _isLoading = false;

      responseModel = ResponseModel(false, 'Validation Failed 56', null);
    }
    _isLoading = false;
    notifyListeners();
    return responseModel;
  }
}
