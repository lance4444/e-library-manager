class Sponsor {
  final int id;
  final String name;
  final String company;
  final String city;
  final String website;
  final String catchPhrase;

  Sponsor({
    required this.id,
    required this.name,
    required this.company,
    required this.city,
    required this.website,
    required this.catchPhrase,
  });

  factory Sponsor.fromJson(Map<String, dynamic> json) {
    return Sponsor(
      id: json['id'],
      name: json['name'] ?? '',
      company: json['company']?['name'] ?? '',
      city: json['address']?['city'] ?? '',
      website: json['website'] ?? '',
      catchPhrase: json['company']?['catchPhrase'] ?? '',
    );
  }
}
