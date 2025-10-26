class University {
  final int? id;
  final String name;
  final String city;
  final String type;
  final String website;
  final String? logoUrl; // ✅ URL ของโลโก้

  University({
    this.id,
    required this.name,
    required this.city,
    required this.type,
    required this.website,
    this.logoUrl,
  });

  factory University.fromMap(Map<String, dynamic> json) {
    return University(
      id: json['id'],
      name: json['name'],
      city: json['city'],
      type: json['type'],
      website: json['website'],
      logoUrl: json['logoUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'city': city,
      'type': type,
      'website': website,
      'logoUrl': logoUrl,
    };
  }

  University copyWith({
    int? id,
    String? name,
    String? city,
    String? type,
    String? website,
    String? logoUrl,
  }) {
    return University(
      id: id ?? this.id,
      name: name ?? this.name,
      city: city ?? this.city,
      type: type ?? this.type,
      website: website ?? this.website,
      logoUrl: logoUrl ?? this.logoUrl,
    );
  }
}
