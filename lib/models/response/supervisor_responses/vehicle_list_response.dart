class VehicleResponse {
  final bool status;
  final int statusCode;
  final String message;
  final List<VehicleData> data;

  VehicleResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory VehicleResponse.fromJson(Map<String, dynamic> json) {
    return VehicleResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: List<VehicleData>.from(
        (json['data'] ?? []).map((item) => VehicleData.fromJson(item)),
      ),
    );
  }
}

class VehicleData {
  final String id;
  final String vehicleName;
  final String vehicleNumber;

  VehicleData({
    required this.id,
    required this.vehicleName,
    required this.vehicleNumber,
  });

  factory VehicleData.fromJson(Map<String, dynamic> json) {
    return VehicleData(
      id: json['id'] ?? '',
      vehicleName: json['vehicleName'] ?? '',
      vehicleNumber: json['vehicleNumber'] ?? '',
    );
  }
}
