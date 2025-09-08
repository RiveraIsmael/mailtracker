class Rule {
  final String id;
  final String name;
  final String? sender;
  final String? subject;
  final String? keyword;
  final DateTime? date;
  final bool notify;

  Rule({
    required this.id,
    required this.name,
    this.sender,
    this.subject,
    this.keyword,
    this.date,
    this.notify = false,
  });
}
