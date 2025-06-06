class TripsResponse {
  final bool status;
  final int statusCode;
  final String message;
  final List<TripData> data;

  TripsResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory TripsResponse.fromJson(Map<String, dynamic> json) {
    return TripsResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: (json['data'] as List).map((e) => TripData.fromJson(e)).toList(),
    );
  }
}

class TripData {
  final String id;
  final String orderId;
  final String vehicleId;
  final String driverId;
  final int currentFuel;
  final int currentMileage;
  final int currentOdometer;
  final String status;
  final String createdAt;
  final String updatedAt;

  TripData({
    required this.id,
    required this.orderId,
    required this.vehicleId,
    required this.driverId,
    required this.currentFuel,
    required this.currentMileage,
    required this.currentOdometer,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TripData.fromJson(Map<String, dynamic> json) {
    return TripData(
      id: json['id'],
      orderId: json['orderId'],
      vehicleId: json['vehicleId'],
      driverId: json['driverId'],
      currentFuel: json['currentFuel'],
      currentMileage: json['currentMileage'],
      currentOdometer: json['currentOdometer'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
