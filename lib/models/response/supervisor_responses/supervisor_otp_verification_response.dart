class SupervisorOtpVerificationResponse {
  final bool status;
  final int statusCode;
  final String message;
  final LoginData? data;

  SupervisorOtpVerificationResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory SupervisorOtpVerificationResponse.fromJson(Map<String, dynamic> json) {
    return SupervisorOtpVerificationResponse(
      status: json['status'],
      statusCode: json['statusCode'],
      message: json['message'],
      data: json['data'] != null ? LoginData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'status': status,
        'statusCode': statusCode,
        'message': message,
        'data': data?.toJson(),
      };
}

class LoginData {
  final String token;
  final UserData user;

  LoginData({
    required this.token,
    required this.user,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      token: json['token'],
      user: UserData.fromJson(json['user']),
    );
  }

  Map<String, dynamic> toJson() => {
        'token': token,
        'user': user.toJson(),
      };
}

class UserData {
  final String id;
  final String designationId;
  final String name;
  final String gender;
  final String mobile;
  final String email;
  final String adhar;
  final String pan;
  final String bankName;
  final String accountNo;
  final String ifsc;
  final int stateId;
  final int cityId;
  final String pincode;
  final String address;
  final String? password;       // already nullable
  final String? image;          // make nullable
  final String? adharImage;     // make nullable
  final String? panImage;       // make nullable
  final String? bankImage;      // make nullable
  final String status;
  final String createdAt;
  final String updatedAt;

  UserData({
    required this.id,
    required this.designationId,
    required this.name,
    required this.gender,
    required this.mobile,
    required this.email,
    required this.adhar,
    required this.pan,
    required this.bankName,
    required this.accountNo,
    required this.ifsc,
    required this.stateId,
    required this.cityId,
    required this.pincode,
    required this.address,
    this.password,
    this.image,
    this.adharImage,
    this.panImage,
    this.bankImage,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'],
      designationId: json['designationId'],
      name: json['name'],
      gender: json['gender'],
      mobile: json['mobile'],
      email: json['email'],
      adhar: json['adhar'],
      pan: json['pan'],
      bankName: json['bankName'],
      accountNo: json['accountNo'],
      ifsc: json['ifsc'],
      stateId: json['stateId'],
      cityId: json['cityId'],
      pincode: json['pincode'],
      address: json['address'],
      password: json['password'],
      image: json['image'],       // nullable
      adharImage: json['adharImage'], // nullable
      panImage: json['panImage'],     // nullable
      bankImage: json['bankImage'],   // nullable
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'designationId': designationId,
        'name': name,
        'gender': gender,
        'mobile': mobile,
        'email': email,
        'adhar': adhar,
        'pan': pan,
        'bankName': bankName,
        'accountNo': accountNo,
        'ifsc': ifsc,
        'stateId': stateId,
        'cityId': cityId,
        'pincode': pincode,
        'address': address,
        'password': password,
        'image': image,
        'adharImage': adharImage,
        'panImage': panImage,
        'bankImage': bankImage,
        'status': status,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}
