class SupervisorOtpVerificationRequest {
  final int mobile;
  final int otp;

  SupervisorOtpVerificationRequest({required this.mobile, required this.otp});

  Map<String, dynamic> toJson() {
    return {
      'mobile': mobile,
      'otp': otp,
    };
  }
}
