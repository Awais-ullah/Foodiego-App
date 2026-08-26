/// Represents the current user's static profile info.
/// No auth in v1 — this is just mock display data.
class UserProfile {
  final String name;
  final String email;
  final String avatarUrl;

  const UserProfile({
    required this.name,
    required this.email,
    required this.avatarUrl,
  });
}