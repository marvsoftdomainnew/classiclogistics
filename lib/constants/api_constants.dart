class ApiConstants {
  // Base URL
  static const String baseUrl = "https://classictrans.in/api/v1";

  // Driver Endpoints

  static const String driversendotpUrl = "$baseUrl/driver-login/send-otp";
  static const String driververifyotpUrl = "$baseUrl/driver-login/verify-otp";
  static const String driverprofileUrl = "$baseUrl/driver/profile";
  static const String drivertripsUrl = "$baseUrl/driver/trips";
  static const String drivercompletedtrip = "$baseUrl/driver/dashboard";
  static const String drivertripdetailsurl =
      "$baseUrl/driver/trips/{vehicleOnboardingId}";

// Super Visor Endpoints
  static const String supervisorverifyotpUrl =
      "$baseUrl/employee-login/verify-otp";
  static const String supervisorsendotpUrl = "$baseUrl/employee-login";
  static const String supervisorprofileUrl = "$baseUrl/employee/profile";
  static const String supervisororderUrl = "$baseUrl/employee/order";
  static const String orderdetailsUrl = "$baseUrl/employee/order";
  static const String updateorderdetailsUrl =
      "$baseUrl/employee/order/update/{orderId}";
  static const String completeorderurl =
      "$baseUrl/employee/order/complete";

  static const String createorderUrl = "$baseUrl/employee/order/create";
  static const String vehicalandvendorurl = "$baseUrl/employee/dashboard";
  static const String vendorlist = "$baseUrl/employee/get-vendor";
  static const String driverlist = "$baseUrl/employee/get-driver";
  static const String vehiclelsit = "$baseUrl/employee/get-vehicle";
  // static String updateCategoryUrl(String categoryId) => "$baseUrl/user/category/$categoryId";
// static const String orderdetail = "$baseUrl/employee/order";
  // vehical
  static const String vehicalrUrl =
      "$baseUrl/employee/vehicle/onboarding/{orderId}";
}
