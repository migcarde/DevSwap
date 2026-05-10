import '../../core/enums/user_status.dart';

class UserEntity {
  final String id;
  final String email;
  final String? displayName;
  final String? photoUrl;
  final UserStatus status;

  const UserEntity({
    required this.id,
    required this.email,
    this.displayName,
    this.photoUrl,
    this.status = UserStatus.active,
  });
}
