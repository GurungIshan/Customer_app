class ResetPayload {
  final String email;
  final String resetCode;
  final String newPassword;

  ResetPayload({
    required this.email,
    required this.resetCode,
    required this.newPassword,
  });
}
