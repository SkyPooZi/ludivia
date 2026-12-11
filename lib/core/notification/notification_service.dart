abstract class NotificationService {
  Future<void> init();

  Future<bool> requestPermission();

  Future<bool> scheduleWeeklyBacklogReminder({
    int weekday = DateTime.friday,
    int hour = 20,
    int minute = 0,
    String body =
        'Backlog-mu menunggu. Buka Ludivia dan pilih satu game malam ini.',
  });

  Future<void> cancelBacklogReminder();
}
