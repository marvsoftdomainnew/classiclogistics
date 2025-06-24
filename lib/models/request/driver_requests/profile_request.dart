class ProfileRequest {
  final String userId; // Optional, based on your backend requirements

  ProfileRequest({required this.userId});

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
    };
  }
}
