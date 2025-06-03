class OtpVerificationResponse {
  final bool status;
  final int statusCode;
  final String message;
  final LoginData? data;

  OtpVerificationResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory OtpVerificationResponse.fromJson(Map<String, dynamic> json) {
    return OtpVerificationResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'] != null ? LoginData.fromJson(json['data']) : null,
    );
  }
}

class LoginData {
  final String token;
  final User user;

  LoginData({
    required this.token,
    required this.user,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      token: json['token'] ?? '',
      user: User.fromJson(json['user']),
    );
  }
}

class User {
  final String id;
  final String name;
  final String dob;
  final String gender;
  final String mobile;
  final String? email;
  final String? emailVerifiedAt;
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

  User({
    required this.id,
    required this.name,
    required this.dob,
    required this.gender,
    required this.mobile,
    this.email,
    this.emailVerifiedAt,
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

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      dob: json['dob'] ?? '',
      gender: json['gender'] ?? '',
      mobile: json['mobile'] ?? '',
      email: json['email'],
      emailVerifiedAt: json['email_verified_at'],
      adhar: json['adhar'],
      licenseNo: json['licenseNo'] ?? '',
      licenseExpiryDate: json['licenseExpiryDate'] ?? '',
      bankName: json['bankName'] ?? '',
      accountNo: json['accountNo'] ?? '',
      ifsc: json['ifsc'] ?? '',
      stateId: json['stateId'] ?? 0,
      cityId: json['cityId'] ?? 0,
      pincode: json['pincode'] ?? '',
      address: json['address'] ?? '',
      image: json['image'] ?? '',
      adharImage: json['adharImage'],
      licenseImage: json['licenseImage'],
      bankImage: json['bankImage'],
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}
