class VendorDashboardResponse {
  final bool status;
  final int statusCode;
  final String message;
  final VendorDashboardData data;

  VendorDashboardResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory VendorDashboardResponse.fromJson(Map<String, dynamic> json) {
    return VendorDashboardResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: VendorDashboardData.fromJson(json['data']),
    );
  }
}

class VendorDashboardData {
  final int totalVendor;
  final int totalVehicle;

  VendorDashboardData({
    required this.totalVendor,
    required this.totalVehicle,
  });

  factory VendorDashboardData.fromJson(Map<String, dynamic> json) {
    return VendorDashboardData(
      totalVendor: json['totalVendor'] ?? 0,
      totalVehicle: json['totalVehicle'] ?? 0,
    );
  }
}
