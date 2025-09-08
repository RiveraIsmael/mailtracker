class Email {
  final String id;
  final String subject;
  final String sender;
  final String snippet;
  final DateTime date;
  final String category;
  final bool isRead;

  Email({
    required this.id,
    required this.subject,
    required this.sender,
    required this.snippet,
    required this.date,
    required this.category,
    required this.isRead,
  });
}
