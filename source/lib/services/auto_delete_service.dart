import 'gmail_service.dart';

class AutoDeleteService {
  final GmailService _gmailService = GmailService();

  Future<void> runDailyAutoDelete() async {
    final now = DateTime.now();
    final emails = await _gmailService.fetchEmailsByCategory('promotions');
    for (var email in emails) {
      if (now.difference(email.date).inDays > 3) {
        await _gmailService.moveToTrash(email.id);
      }
    }
  }
}
