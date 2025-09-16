class SupervisorSendOtpRequest {
  final int mobile;

  SupervisorSendOtpRequest({required this.mobile});

  Map<String, dynamic> toJson() {
    return {
      'mobile': mobile,
    };
  }
}
