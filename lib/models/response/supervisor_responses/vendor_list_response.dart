class VendorListResponse {
  String? status;
  List<VendorData>? data;

  VendorListResponse({this.status, this.data});

  factory VendorListResponse.fromJson(Map<String, dynamic> json) {
    return VendorListResponse(
      status: json['status'],
      data: (json['data'] as List<dynamic>?)
          ?.map((item) => VendorData.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'data': data?.map((item) => item.toJson()).toList(),
    };
  }
}

class VendorData {
  String? id;
  String? tradeName;

  VendorData({this.id, this.tradeName});

  factory VendorData.fromJson(Map<String, dynamic> json) {
    return VendorData(
      id: json['id'],
      tradeName: json['tradeName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tradeName': tradeName,
    };
  }
}