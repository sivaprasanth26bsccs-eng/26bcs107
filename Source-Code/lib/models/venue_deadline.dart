enum SubmissionStatus { drafting, submitted, underReview, accepted, skipped }

enum DeadlineSource { official, userEntered }

/// Conference or journal submission deadline.
class VenueDeadline {
  const VenueDeadline({
    required this.id,
    required this.venueName,
    required this.track,
    required this.deadlineDate,
    this.timezone = 'AoE (UTC-12)',
    this.status = SubmissionStatus.drafting,
    this.source = DeadlineSource.official,
    this.sourceUrl = '',
  });

  final String id;
  final String venueName;
  final String track;
  final DateTime deadlineDate;
  final String timezone;
  final SubmissionStatus status;
  final DeadlineSource source;
  final String sourceUrl;

  VenueDeadline copyWith({SubmissionStatus? status}) => VenueDeadline(
        id: id,
        venueName: venueName,
        track: track,
        deadlineDate: deadlineDate,
        timezone: timezone,
        status: status ?? this.status,
        source: source,
        sourceUrl: sourceUrl,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'venueName': venueName,
        'track': track,
        'deadlineDate': deadlineDate.toIso8601String(),
        'timezone': timezone,
        'status': status.name,
        'source': source.name,
        'sourceUrl': sourceUrl,
      };

  factory VenueDeadline.fromJson(Map<String, dynamic> json) => VenueDeadline(
        id: json['id'] as String,
        venueName: json['venueName'] as String,
        track: json['track'] as String,
        deadlineDate: DateTime.parse(json['deadlineDate'] as String),
        timezone: (json['timezone'] as String?) ?? 'AoE (UTC-12)',
        status: SubmissionStatus.values.firstWhere(
          (e) => e.name == json['status'],
          orElse: () => SubmissionStatus.drafting,
        ),
        source: DeadlineSource.values.firstWhere(
          (e) => e.name == json['source'],
          orElse: () => DeadlineSource.official,
        ),
        sourceUrl: (json['sourceUrl'] as String?) ?? '',
      );
}
