class OrderDetailResponse {
  final bool status;
  final int statusCode;
  final String message;
  final OrderData data;

  OrderDetailResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory OrderDetailResponse.fromJson(Map<String, dynamic> json) {
    return OrderDetailResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: OrderData.fromJson(json['data']),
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
  final String status;
  final String createdAt;
  final String updatedAt;
  final List<VehicleOnboarding> vehicleOnboarding;
  final Vendor vendor;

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
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.vehicleOnboarding,
    required this.vendor,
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
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      vehicleOnboarding: (json['vehicle_onboarding'] as List)
          .map((e) => VehicleOnboarding.fromJson(e))
          .toList(),
      vendor: Vendor.fromJson(json['vendor']),
    );
  }
}

class VehicleOnboarding {
  final String? id;
  final String? orderId;
  final String? vehicleId;
  final String? driverId;
  final int? isLocalDriver;
  final String? driverName;
  final String? driverMobile;
  final String? vehicleNo;
  final String? givenFuel;
  final String? otherAssets;
  final String? status;
  final String? createdAt;
  final String? updatedAt;
  final Driver? driver;

  VehicleOnboarding({
    this.id,
    this.orderId,
    this.vehicleId,
    this.driverId,
    this.isLocalDriver,
    this.driverName,
    this.driverMobile,
    this.vehicleNo,
    this.givenFuel,
    this.otherAssets,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.driver,
  });

  factory VehicleOnboarding.fromJson(Map<String, dynamic> json) {
    return VehicleOnboarding(
      id: json['id'],
      orderId: json['orderId'],
      vehicleId: json['vehicleId'],
      driverId: json['driverId'],
      isLocalDriver: json['isLocalDriver'],
      driverName: json['driverName'],
      driverMobile: json['driverMobile'],
      vehicleNo: json['vehicleNo'],
      givenFuel: json['givenFuel'],
      otherAssets: json['otherAssets'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      driver: json['driver'] != null ? Driver.fromJson(json['driver']) : null,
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
  final String? licenseNo;
  final String licenseExpiryDate;
  final String bankName;
  final String accountNo;
  final String ifsc;
  final int stateId;
  final int cityId;
  final String pincode;
  final String address;
  final String image;
  final String adharImage;
  final String licenseImage;
  final String bankImage;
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
    required this.adharImage,
    required this.licenseImage,
    required this.bankImage,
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

class Vendor {
  final String id;
  final String legalName;
  final String tradeName;
  final String contactPerson;
  final String mobile;
  final String email;
  final String panNo;
  final String gst;
  final String state;
  final String city;
  final String pincode;
  final String address;
  final String gstCertificate;
  final String agreement;
  final String status;
  final String createdAt;
  final String updatedAt;

  Vendor({
    required this.id,
    required this.legalName,
    required this.tradeName,
    required this.contactPerson,
    required this.mobile,
    required this.email,
    required this.panNo,
    required this.gst,
    required this.state,
    required this.city,
    required this.pincode,
    required this.address,
    required this.gstCertificate,
    required this.agreement,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Vendor.fromJson(Map<String, dynamic> json) {
    return Vendor(
      id: json['id'],
      legalName: json['legalName'],
      tradeName: json['tradeName'],
      contactPerson: json['contactPerson'],
      mobile: json['mobile'],
      email: json['email'],
      panNo: json['panNo'],
      gst: json['gst'],
      state: json['state'],
      city: json['city'],
      pincode: json['pincode'],
      address: json['address'],
      gstCertificate: json['gstCertificate'],
      agreement: json['agreement'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
