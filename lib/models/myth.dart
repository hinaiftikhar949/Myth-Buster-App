class Myth {
  final String title;
  final String description;
  final String truth;
  
  final List<String> images;

  Myth({
    required this.title,
    required this.description,
    required this.truth,
    required this.images,
  });

  factory Myth.fromJson(Map<String, dynamic> json) {
    return Myth(
      title: json['Title'] as String,
      description: json['Description'] as String,
      truth: json['Truth'] as String,
      images: List<String>.from(json['Images'] as List),
    );
  }
}
