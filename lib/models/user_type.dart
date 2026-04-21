enum UserType {
  admin,
  user,
}

extension UserTypeExtension on UserType {
  String get value {
    switch (this) {
      case UserType.admin:
        return 'admin';
      case UserType.user:
        return 'user';
    }
  }

  static UserType fromString(String value) {
    switch (value.toLowerCase()) {
      case 'admin':
        return UserType.admin;
      case 'user':
        return UserType.user;
      default:
        return UserType.user; // Default to user
    }
  }
}
