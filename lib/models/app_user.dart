enum UserRole { customer, store }

class AppUser {
  final String username;
  final UserRole role;
  final String displayName;

  const AppUser({
    required this.username,
    required this.role,
    required this.displayName,
  });
}
