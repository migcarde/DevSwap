enum UserStatus {
  active('ACTIVE'),
  suspended('SUSPENDED'),
  unknown('UNKNOWN');

  final String value;
  const UserStatus(this.value);

  static UserStatus fromString(String? status) {
    return UserStatus.values.firstWhere(
      (e) => e.value == status?.toUpperCase(),
      orElse: () => UserStatus.unknown,
    );
  }
}
