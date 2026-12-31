/// Represents an ordered reading list / queue of papers.
class ReadingList {
  const ReadingList({
    required this.id,
    required this.name,
    this.paperIds = const [],
    this.priority = 1,
  });

  final String id;
  final String name;
  final List<String> paperIds;
  final int priority;

  ReadingList copyWith({
    String? name,
    List<String>? paperIds,
    int? priority,
  }) =>
      ReadingList(
        id: id,
        name: name ?? this.name,
        paperIds: paperIds ?? this.paperIds,
        priority: priority ?? this.priority,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'paperIds': paperIds,
        'priority': priority,
      };

  factory ReadingList.fromJson(Map<String, dynamic> json) => ReadingList(
        id: json['id'] as String,
        name: json['name'] as String,
        paperIds: List<String>.from((json['paperIds'] as List<dynamic>?) ?? const []),
        priority: (json['priority'] as int?) ?? 1,
      );
}
