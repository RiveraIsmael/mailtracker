import 'package:flutter/material.dart';
import '../models/email.dart';
import '../services/gmail_service.dart';

class EmailList extends StatelessWidget {
  final List<Email> emails;
  final String category;
  final List rules;
  final void Function(Email)? onNotify;

  const EmailList({Key? key, required this.emails, required this.category, this.rules = const [], this.onNotify}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(category),
      children: emails.map((email) {
        final matchesRule = rules.any((rule) {
          if (rule.sender != null && email.sender.contains(rule.sender)) return true;
          if (rule.subject != null && email.subject.contains(rule.subject)) return true;
            if (rule.keyword != null && email.snippet.contains(rule.keyword)) return true;
          if (rule.date != null && email.date.isAfter(rule.date)) return true;
          return false;
        });
        return ListTile(
          title: Text(email.subject,
            style: matchesRule ? const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold) : null,
          ),
          subtitle: Text(email.sender),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!email.isRead) const Icon(Icons.mark_email_unread),
              if (matchesRule && onNotify != null)
                IconButton(
                  icon: const Icon(Icons.notifications_active),
                  tooltip: 'Notificar',
                  onPressed: () => onNotify!(email),
                ),
              IconButton(
                icon: const Icon(Icons.delete),
                tooltip: 'Mover a papelera',
                onPressed: () async {
                  final gmailService = GmailService();
                  await gmailService.moveToTrash(email.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Correo movido a la papelera')),
                  );
                },
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
