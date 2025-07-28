class DriverDashboardResponse {
  final bool status;
  final int statusCode;
  final String message;
  final DashboardData data;

  DriverDashboardResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory DriverDashboardResponse.fromJson(Map<String, dynamic> json) {
    return DriverDashboardResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: DashboardData.fromJson(json['data']),
    );
  }
}

class DashboardData {
  final int totalTrip;
  final int completedTrip;

  DashboardData({
    required this.totalTrip,
    required this.completedTrip,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    return DashboardData(
      totalTrip: json['totalTrip'] ?? 0,
      completedTrip: json['completedTrip'] ?? 0,
    );
  }
}
