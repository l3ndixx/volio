class VolunteerGroup {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final int membersCount;
  final String category;
  final bool isJoined;

  const VolunteerGroup({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.membersCount,
    required this.category,
    this.isJoined = false,
  });
}
