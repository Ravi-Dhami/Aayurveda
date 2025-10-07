class APIConstants {
  static const String BASE_URL = "http://paywellapi.ducem.in/api/";

  /// ------------------------------------------Authentication ------------------------------------------///
  static const String LOGIN = "Authentication/GetLogin?ClientCode=";
  static const String VALIDATE_LOGIN = "Authentication/ValidateClientLoginForMobile";
  static const String VALIDATE_LICENSE = "ValidateLock/ValidateESSLicence";
  static const String LOGIN_AS_LIST = "Authentication/GetLoginAsEmpList";
}
