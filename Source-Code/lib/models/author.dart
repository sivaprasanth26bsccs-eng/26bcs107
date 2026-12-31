/// Represents an academic author.
class Author {
  const Author({
    required this.id,
    required this.name,
    this.affiliation = '',
    this.orcid = '',
  });

  final String id;
  final String name;
  final String affiliation;
  final String orcid;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'affiliation': affiliation,
        'orcid': orcid,
      };

  factory Author.fromJson(Map<String, dynamic> json) => Author(
        id: json['id'] as String,
        name: json['name'] as String,
        affiliation: (json['affiliation'] as String?) ?? '',
        orcid: (json['orcid'] as String?) ?? '',
      );
}
