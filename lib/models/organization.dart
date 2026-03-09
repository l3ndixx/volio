class Organization {
  final String id;
  final String name;
  final String description;
  final String mission;
  final String imageUrl;
  final String contactEmail;
  final String contactPhone;
  final int membersCount;
  final List<String> tags;

  const Organization({
    required this.id,
    required this.name,
    required this.description,
    required this.mission,
    required this.imageUrl,
    required this.contactEmail,
    required this.contactPhone,
    required this.membersCount,
    this.tags = const [],
  });
}
