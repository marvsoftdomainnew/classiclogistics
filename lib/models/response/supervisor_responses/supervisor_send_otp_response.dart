class SupervisorSendOtpResponse {
  final bool status;
  final int statusCode;
  final String message;

  SupervisorSendOtpResponse({
    required this.status,
    required this.statusCode,
    required this.message,
  });

  factory SupervisorSendOtpResponse.fromJson(Map<String, dynamic> json) {
    return SupervisorSendOtpResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statusCode': statusCode,
      'message': message,
    };
  }
}
