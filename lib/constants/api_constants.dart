class ApiConstants {
  // Base URL
  static const String baseUrl = 
      "https://classictrans.in/api/v1";

  // Driver Endpoints

  static const String driversendotpUrl = "$baseUrl/driver-login/send-otp";
  static const String driververifyotpUrl = "$baseUrl/driver-login/verify-otp";
  static const String driverprofileUrl = "$baseUrl/driver/profile";
  static const String drivertripsUrl = "$baseUrl/driver/trips";
  static const String drivertripdetailsurl = "$baseUrl/driver/trips/{vehicleOnboardingId}";

// Super Visor Endpoints
  // static const String supervisorsendotpUrl = "$baseUrl/driver-login/send-otp";
  static const String supervisorsendotpUrl = "$baseUrl/employee-login";
  static const String supervisorprofileUrl = "$baseUrl/employee/profile";
  static const String supervisororderUrl = "$baseUrl/employee/order";
  static const String findorderdetailsUrl = "$baseUrl/employee/order/{orderId}";
  // static String updateCategoryUrl(String categoryId) => "$baseUrl/user/category/$categoryId";

  // vehical
    static const String vehicalrUrl = "$baseUrl/employee/vehicle/onboarding/{orderId}";
}
