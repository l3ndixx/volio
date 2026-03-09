class VolunteerEvent {
  final String id;
  final String title;
  final String description;
  final String location;
  final DateTime date;
  final String imageUrl;
  final String organizationName;
  final int spotsTotal;
  final int spotsTaken;
  final List<String> tags;
  final int volunteerHours;

  const VolunteerEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.date,
    required this.imageUrl,
    required this.organizationName,
    required this.spotsTotal,
    required this.spotsTaken,
    this.tags = const [],
    this.volunteerHours = 3,
  });

  int get spotsLeft => spotsTotal - spotsTaken;
  bool get isFull => spotsLeft <= 0;
}
