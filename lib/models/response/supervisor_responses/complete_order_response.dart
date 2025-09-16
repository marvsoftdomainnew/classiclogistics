class OrderStatusResponse {
  final bool status;
  final int statusCode;
  final String message;

  OrderStatusResponse({
    required this.status,
    required this.statusCode,
    required this.message,
  });

  factory OrderStatusResponse.fromJson(Map<String, dynamic> json) {
    return OrderStatusResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
    );
  }
}
