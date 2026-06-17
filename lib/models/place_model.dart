class Place {
  final String id;
  final String name;
  final String city;
  final String category;
  final String imageUrl;
  final String description;
  final double rating;
  final double lat;
  final double lng;

  Place({
    required this.id,
    required this.name,
    required this.city,
    required this.category,
    required this.imageUrl,
    required this.description,
    required this.rating,
    required this.lat,
    required this.lng,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: json['id'],
      name: json['name'],
      city: json['city'],
      category: json['category'],
      imageUrl: json['imageUrl'],
      description: json['description'],
      rating: (json['rating'] as num).toDouble(),
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'city': city,
      'category': category,
      'imageUrl': imageUrl,
      'description': description,
      'rating': rating,
      'lat': lat,
      'lng': lng,
    };
  }
}
