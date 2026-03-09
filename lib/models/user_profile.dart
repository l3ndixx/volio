class UserProfile {
  final String id;
  final String name;
  final String email;
  final String avatarUrl;
  final int volunteerHours;
  final int eventsAttended;
  final int groupsJoined;
  final List<String> badges;

  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.avatarUrl,
    this.volunteerHours = 0,
    this.eventsAttended = 0,
    this.groupsJoined = 0,
    this.badges = const [],
  });
}
