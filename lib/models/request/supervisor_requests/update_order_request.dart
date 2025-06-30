class UpdateOrderRequest {
  String employeeId;
  String vendorId;
  String source;
  String destination;
  String distance;
  String cost;
  String advanceCost;
  bool islocalDriver;
  String vehicle;
  String driver;
  String driverName;
  String driverMobile;
  String vehicleNo;

  UpdateOrderRequest({
    required this.employeeId,
    required this.vendorId,
    required this.source,
    required this.destination,
    required this.distance,
    required this.cost,
    required this.advanceCost,
    required this.islocalDriver,
    required this.vehicle,
    required this.driver,
    required this.driverName,
    required this.driverMobile,
    required this.vehicleNo,
  });

  Map<String, dynamic> toJson() => {
        "employeeId": employeeId,
        "vendorId": vendorId,
        "source": source,
        "destination": destination,
        "distance": distance,
        "cost": cost,
        "advanceCost": advanceCost,
        "islocalDriver": islocalDriver,
        "vehicle": vehicle,
        "driver": driver,
        "driverName": driverName,
        "driverMobile": driverMobile,
        "vehicleNo": vehicleNo,
      };
}
