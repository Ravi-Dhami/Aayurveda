import 'package:aayurveda/common/utils/app_prefrence.dart';
import 'package:aayurveda/common/widget/date_format.dart';
import 'package:aayurveda/data/dataSource/repository/api_response.dart';
import 'package:aayurveda/data/model/login/punch_data_model.dart';
import 'package:aayurveda/data/model/response/base/response_model.dart';
import 'package:aayurveda/data/repository/single_epunch_repo.dart';
import 'package:flutter/material.dart';

// var _dashProvider = sl.get<DashProvider>();

class SingleEPunchProvider with ChangeNotifier {
  final SingleEPunchRepo singleEPunchRepo;
  SingleEPunchProvider({required this.singleEPunchRepo});

  /// variable
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  ///
  final TextEditingController dropdownController = TextEditingController();

  ///model
  List<EPunchEmpDetailTableModel>? ePunchEmpDetailTableModel;

  /// Api call functions
// E-Punch Employee Detail
  Future<ResponseModel> ePunchEmpDetail({String? date}) async {
    ResponseModel responseModel;
    int? empCode = singleEPunchRepo.getValue(AppLocal.EMPCODE);
    String? _currentTime = AppDateFormat().dateMonthYear("2025-07-05");
    try {
      ApiResponse apiRegisterResponse = await singleEPunchRepo
          .ePunchIndicator({"EmpCode": "$empCode", "sDate": "${date ?? _currentTime}"});

      if (apiRegisterResponse.response?.statusCode == 200) {
        if (apiRegisterResponse.response?.data["message"] == "Data Found") {
          responseModel = ResponseModel(
              true, "Single Punch Emp Detail Response Success", ePunchEmpDetailTableModel);
        } else {
          throw Error.safeToString("Single Punch Emp Detail Failed");
        }
      } else {
        throw Error.safeToString("Single Punch Emp Detail Failed");
      }
    } catch (e) {
      responseModel = ResponseModel(false, 'Single Punch Emp Detail Response Failed', null);
    }
    notifyListeners();
    return responseModel;
  }
}
