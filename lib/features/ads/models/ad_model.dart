class AdModel {
  final String id;
  final String title;
  final String imageUrl;
  final String description;
  final String status; // e.g., 'active', 'inactive'
  final DateTime createdAt;

  AdModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.description,
    required this.status,
    required this.createdAt,
  });

  factory AdModel.fromJson(Map<String, dynamic> json) {
    return AdModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      description: json['description'] ?? '',
      status: json['status'] ?? 'inactive',
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'imageUrl': imageUrl,
      'description': description,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
