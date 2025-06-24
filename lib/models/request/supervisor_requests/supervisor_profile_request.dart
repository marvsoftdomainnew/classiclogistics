class SupervisorProfileRequest {
  final String userId; // Optional, based on your backend requirements

  SupervisorProfileRequest({required this.userId});

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
    };
  }
}
