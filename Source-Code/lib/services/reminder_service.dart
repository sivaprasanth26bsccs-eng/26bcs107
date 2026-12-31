import '../models/deadline_reminder.dart';
import '../models/venue_deadline.dart';

/// Manages local reminder scheduling logic (in-app for prototype/web).
class ReminderService {
  Duration timeUntil(VenueDeadline deadline, {DateTime? now}) {
    final reference = now ?? DateTime.now();
    return deadline.deadlineDate.difference(reference);
  }

  bool isReminderDue(
    VenueDeadline deadline,
    DeadlineReminder reminder, {
    DateTime? now,
  }) {
    if (!reminder.isEnabled) return false;
    final remaining = timeUntil(deadline, now: now);
    return !remaining.isNegative && remaining.inDays <= reminder.daysBefore;
  }
}
