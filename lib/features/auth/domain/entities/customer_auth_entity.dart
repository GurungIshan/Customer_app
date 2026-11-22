class CustomerAuthEntity {
  final String? accessToken;
  final String? tokenType;
  final int? expiresIn;
  final String? refreshToken;
  final String? otpCode;
  final String? issued;
  final String? expires;
  final String? error;
  final String? errorDescription;

  CustomerAuthEntity({
    this.accessToken,
    this.tokenType,
    this.expiresIn,
    this.refreshToken,
    this.otpCode,
    this.issued,
    this.expires,
    this.error,
    this.errorDescription,
  });
}