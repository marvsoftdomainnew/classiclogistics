class CreateOrderResponse {
  final bool status;
  final int statusCode;
  final String message;
  final CreateOrderData data;

  CreateOrderResponse({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory CreateOrderResponse.fromJson(Map<String, dynamic> json) {
    return CreateOrderResponse(
      status: json['status'] ?? false,
      statusCode: json['statusCode'] ?? 0,
      message: json['message'] ?? '',
      data: CreateOrderData.fromJson(json['data']),
    );
  }
}

class CreateOrderData {
  final String orderNo;
  final String date;
  final String employeeId;
  final String vendorId;
  final String source;
  final String destination;
  final String distance;
  final String cost;
  final String advanceAmount;
  final String id;
  final String updatedAt;
  final String createdAt;

  CreateOrderData({
    required this.orderNo,
    required this.date,
    required this.employeeId,
    required this.vendorId,
    required this.source,
    required this.destination,
    required this.distance,
    required this.cost,
    required this.advanceAmount,
    required this.id,
    required this.updatedAt,
    required this.createdAt,
  });

  factory CreateOrderData.fromJson(Map<String, dynamic> json) {
    return CreateOrderData(
      orderNo: json['orderNo'] ?? '',
      date: json['date'] ?? '',
      employeeId: json['employeeId'] ?? '',
      vendorId: json['vendorId'] ?? '',
      source: json['source'] ?? '',
      destination: json['destination'] ?? '',
      distance: json['distance'] ?? '',
      cost: json['cost'] ?? '',
      advanceAmount: json['advanceAmount'] ?? '',
      id: json['id'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }
}
