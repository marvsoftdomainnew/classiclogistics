// class TripsResponse {
//   final bool status;
//   final int statusCode;
//   final String message;
//   final List<TripData> data;

//   TripsResponse({
//     required this.status,
//     required this.statusCode,
//     required this.message,
//     required this.data,
//   });

//   factory TripsResponse.fromJson(Map<String, dynamic> json) {
//     return TripsResponse(
//       status: json['status'],
//       statusCode: json['statusCode'],
//       message: json['message'],
//       data: (json['data'] as List).map((e) => TripData.fromJson(e)).toList(),
//     );
//   }
// }

// class TripData {
//   final String id;
//   final String orderId;
//   final String vehicleId;
//   final String driverId;
//   final int currentFuel;
//   final int currentMileage;
//   final int currentOdometer;
//   final String status;
//   final String createdAt;
//   final String updatedAt;

//   TripData({
//     required this.id,
//     required this.orderId,
//     required this.vehicleId,
//     required this.driverId,
//     required this.currentFuel,
//     required this.currentMileage,
//     required this.currentOdometer,
//     required this.status,
//     required this.createdAt,
//     required this.updatedAt,
//   });

//   factory TripData.fromJson(Map<String, dynamic> json) {
//     return TripData(
//       id: json['id'],
//       orderId: json['orderId'],
//       vehicleId: json['vehicleId'],
//       driverId: json['driverId'],
//       currentFuel: json['currentFuel'],
//       currentMileage: json['currentMileage'],
//       currentOdometer: json['currentOdometer'],
//       status: json['status'],
//       createdAt: json['created_at'],
//       updatedAt: json['updated_at'],
//     );
//   }
// }



class TripResponse {
  final bool status;
  final int statusCode;
  final String message;
  final List<TripData> data;

  TripResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory TripResponse.fromJson(Map<String, dynamic> json) {
    return TripResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: List<TripData>.from(
        (json['data'] ?? []).map((item) => TripData.fromJson(item)),
      ),
    );
  }
}

class TripData {
  final String id;
  final String orderId;
  final String vehicleId;
  final String driverId;
  final int isLocalDriver;
  final String? driverName;
  final String? driverMobile;
  final String? vehicleNo;
  final int? givenFuel;
  final String? otherAssets;
  final String status;
  final String createdAt;
  final String updatedAt;

  TripData({
    required this.id,
    required this.orderId,
    required this.vehicleId,
    required this.driverId,
    required this.isLocalDriver,
    this.driverName,
    this.driverMobile,
    this.vehicleNo,
    this.givenFuel,
    this.otherAssets,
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
      isLocalDriver: json['isLocalDriver'] ?? 0,
      driverName: json['driverName'],
      driverMobile: json['driverMobile'],
      vehicleNo: json['vehicleNo'],
      givenFuel: json['givenFuel'],
      otherAssets: json['otherAssets'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
