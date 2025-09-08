import 'package:flutter/material.dart';
import '../models/rule.dart';

class RuleList extends StatelessWidget {
  final List<Rule> rules;
  final void Function(String) onRemove;

  const RuleList({Key? key, required this.rules, required this.onRemove}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: rules.map((rule) => ListTile(
        title: Text(rule.name),
        subtitle: Text('Remitente: ${rule.sender ?? '-'}'),
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: () => onRemove(rule.id),
        ),
      )).toList(),
    );
  }
}
