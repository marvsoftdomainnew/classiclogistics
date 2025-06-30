class CreateOrderRequest {
  final String date;
  final String employeeId;
  final String vendorId;
  final String source;
  final String destination;
  final String distance;
  final String cost;
  final String advanceCost;
  final bool islocalDriver;
  final String vehicleId;
  final String driverId;
  final String driverName;
  final String driverMobile;
  final String vehicleNo;

  CreateOrderRequest({
    required this.date,
    required this.employeeId,
    required this.vendorId,
    required this.source,
    required this.destination,
    required this.distance,
    required this.cost,
    required this.advanceCost,
    required this.islocalDriver,
    required this.vehicleId,
    required this.driverId,
    required this.driverName,
    required this.driverMobile,
    required this.vehicleNo,
  });

  Map<String, dynamic> toJson() {
    return {
      "date": date,
      "employeeId": employeeId,
      "vendorId": vendorId,
      "source": source,
      "destination": destination,
      "distance": distance,
      "cost": cost,
      "advanceCost": advanceCost,
      "islocalDriver": islocalDriver,
      "vehicleId": vehicleId,
      "driverId": driverId,
      "driverName": driverName,
      "driverMobile": driverMobile,
      "vehicleNo": vehicleNo,
    };
  }
}
