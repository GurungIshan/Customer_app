class UploadImageResponse {
  final bool success;
  final String? url;
  final String? message;

  UploadImageResponse({
    required this.success,
    this.url,
    this.message,
  });

  factory UploadImageResponse.fromJson(Map<String, dynamic> json) {
    return UploadImageResponse(
      success: json['success'] ?? false,
      url: json['url'],
      message: json['message'],
    );
  }
}
