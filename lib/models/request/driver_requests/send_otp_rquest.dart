class SendOtpRequest {
  final int mobile;

  SendOtpRequest({required this.mobile});

  Map<String, dynamic> toJson() {
    return {
      'mobile': mobile,
    };
  }
}
