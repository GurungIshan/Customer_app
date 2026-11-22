import '../../domain/entities/customer_auth_entity.dart';

class CustomerAuthModel extends CustomerAuthEntity {
  CustomerAuthModel({
    super.accessToken,
    super.tokenType,
    super.expiresIn,
    super.refreshToken,
    super.otpCode,
    super.issued,
    super.expires,
    super.error,
    super.errorDescription,
  });

  factory CustomerAuthModel.fromJson(Map<String, dynamic> json) {
    return CustomerAuthModel(
      accessToken: json['access_token'],
      tokenType: json['token_type'],
      expiresIn: json['expires_in'],
      refreshToken: json['refresh_token'],
      otpCode: json['otp_code'],
      issued: json['.issued'],
      expires: json['.expires'],
      error: json['error'],
      errorDescription: json['error_description'],
    );
  }
}