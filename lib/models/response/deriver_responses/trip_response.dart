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
  final String? tripDate;

  final Driver? driver;
  final Order? order;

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
    this.tripDate,
    this.driver,
    this.order,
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
      tripDate: json['date'],
      driver: json['driver'] != null ? Driver.fromJson(json['driver']) : null,
      order: json['order'] != null ? Order.fromJson(json['order']) : null,
    );
  }
}
class Driver {
  final String id;
  final String name;
  final String dob;
  final String gender;
  final String mobile;
  final String email;
  final String? adhar;
  final String licenseNo;
  final String licenseExpiryDate;
  final String bankName;
  final String accountNo;
  final String ifsc;
  final int stateId;
  final int cityId;
  final String pincode;
  final String address;
  final String image;
  final String? adharImage;
  final String? licenseImage;
  final String? bankImage;
  final String status;
  final String createdAt;
  final String updatedAt;

  Driver({
    required this.id,
    required this.name,
    required this.dob,
    required this.gender,
    required this.mobile,
    required this.email,
    this.adhar,
    required this.licenseNo,
    required this.licenseExpiryDate,
    required this.bankName,
    required this.accountNo,
    required this.ifsc,
    required this.stateId,
    required this.cityId,
    required this.pincode,
    required this.address,
    required this.image,
    this.adharImage,
    this.licenseImage,
    this.bankImage,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Driver.fromJson(Map<String, dynamic> json) {
    return Driver(
      id: json['id'],
      name: json['name'],
      dob: json['dob'],
      gender: json['gender'],
      mobile: json['mobile'],
      email: json['email'],
      adhar: json['adhar'],
      licenseNo: json['licenseNo'],
      licenseExpiryDate: json['licenseExpiryDate'],
      bankName: json['bankName'],
      accountNo: json['accountNo'],
      ifsc: json['ifsc'],
      stateId: json['stateId'],
      cityId: json['cityId'],
      pincode: json['pincode'],
      address: json['address'],
      image: json['image'],
      adharImage: json['adharImage'],
      licenseImage: json['licenseImage'],
      bankImage: json['bankImage'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
class Order {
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
  final String status;
  final String createdAt;
  final String updatedAt;

  Order({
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
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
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
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
