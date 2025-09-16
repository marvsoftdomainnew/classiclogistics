class SendOtpResponse {
  final bool status;
  final int statusCode;
  final String message;

  SendOtpResponse({
    required this.status,
    required this.statusCode,
    required this.message,
  });

  factory SendOtpResponse.fromJson(Map<String, dynamic> json) {
    return SendOtpResponse(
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
