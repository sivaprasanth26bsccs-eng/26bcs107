/// Local reminder linked to a conference or journal deadline.
class DeadlineReminder {
  const DeadlineReminder({
    required this.id,
    required this.deadlineId,
    required this.daysBefore,
    this.isEnabled = true,
  });

  final String id;
  final String deadlineId;
  final int daysBefore;
  final bool isEnabled;

  DeadlineReminder copyWith({bool? isEnabled, int? daysBefore}) =>
      DeadlineReminder(
        id: id,
        deadlineId: deadlineId,
        daysBefore: daysBefore ?? this.daysBefore,
        isEnabled: isEnabled ?? this.isEnabled,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'deadlineId': deadlineId,
        'daysBefore': daysBefore,
        'isEnabled': isEnabled,
      };

  factory DeadlineReminder.fromJson(Map<String, dynamic> json) =>
      DeadlineReminder(
        id: json['id'] as String,
        deadlineId: json['deadlineId'] as String,
        daysBefore: json['daysBefore'] as int,
        isEnabled: (json['isEnabled'] as bool?) ?? true,
      );
}
