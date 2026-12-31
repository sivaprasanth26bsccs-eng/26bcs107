/// Represents a research topic or keyword that a user can follow.
class Topic {
  const Topic({
    required this.id,
    required this.name,
    this.isFollowed = false,
  });

  final String id;
  final String name;
  final bool isFollowed;

  Topic copyWith({String? id, String? name, bool? isFollowed}) => Topic(
        id: id ?? this.id,
        name: name ?? this.name,
        isFollowed: isFollowed ?? this.isFollowed,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'isFollowed': isFollowed,
      };

  factory Topic.fromJson(Map<String, dynamic> json) => Topic(
        id: json['id'] as String,
        name: json['name'] as String,
        isFollowed: (json['isFollowed'] as bool?) ?? false,
      );
}
