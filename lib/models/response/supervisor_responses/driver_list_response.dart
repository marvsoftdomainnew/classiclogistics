class DriverListResponse {
  final String status;
  final List<DriverData> data;

  DriverListResponse({
    required this.status,
    required this.data,
  });

  factory DriverListResponse.fromJson(Map<String, dynamic> json) {
    return DriverListResponse(
      status: json['status'] ?? '',
      data: List<DriverData>.from(
        (json['data'] ?? []).map((item) => DriverData.fromJson(item)),
      ),
    );
  }
}

class DriverData {
  final String id;
  final String name;

  DriverData({
    required this.id,
    required this.name,
  });

  factory DriverData.fromJson(Map<String, dynamic> json) {
    return DriverData(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
    );
  }
}
