class OrdersResponse {
  final bool status;
  final int statusCode;
  final String message;
  final List<OrderData> data;

  OrdersResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory OrdersResponse.fromJson(Map<String, dynamic> json) {
    return OrdersResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: (json['data'] as List)
          .map((item) => OrderData.fromJson(item))
          .toList(),
    );
  }
}

class OrderData {
  final String id;
  final String orderNo;
  final String vendorId;
  final String employeeId;
  final String date;
  final String source;
  final String destination;
  final String distance;
  final String cost;
  final String advanceAmount;
  final int noOfVehicles;
  final String status;
  final String createdAt;
  final String updatedAt;

  final bool? islocalDriver;

  final String? driverName;
  final String? driverMobile;
  final String? vehicleNo;
  final String? name;
  final String? vehicleName;

  OrderData({
    required this.id,
    required this.orderNo,
    required this.vendorId,
    required this.employeeId,
    required this.date,
    required this.source,
    required this.destination,
    required this.distance,
    required this.cost,
    required this.advanceAmount,
    required this.noOfVehicles,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.islocalDriver,
    this.driverName,
    this.driverMobile,
    this.vehicleNo,
    this.name,
    this.vehicleName,
  });

  factory OrderData.fromJson(Map<String, dynamic> json) {
    return OrderData(
      id: json['id'],
      orderNo: json['orderNo'],
      vendorId: json['vendorId'],
      employeeId: json['employeeId'],
      date: json['date'],
      source: json['source'],
      destination: json['destination'],
      distance: json['distance'],
      cost: json['cost'],
      advanceAmount: json['advanceAmount'],
      noOfVehicles: int.tryParse(json['noOfVehicles']?.toString() ?? '0') ?? 0,

      // noOfVehicles: json['noOfVehicles'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],

      islocalDriver: json['islocalDriver'],
      driverName: json['driverName'],
      driverMobile: json['driverMobile'],
      vehicleNo: json['vehicleNo'],
      name: json['name'],
      vehicleName: json['vehicleName'],
    );
  }
}
