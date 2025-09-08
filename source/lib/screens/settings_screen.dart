import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../widgets/rule_list.dart';
import '../models/rule.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Configuración')),
      body: Column(
        children: [
          SwitchListTile(
            title: const Text('Modo oscuro'),
            value: provider.isDarkMode,
            onChanged: (val) => provider.toggleDarkMode(),
          ),
          SwitchListTile(
            title: const Text('Eliminación automática'),
            value: provider.autoDeleteEnabled,
            onChanged: provider.toggleAutoDelete,
          ),
          const Divider(),
          const Text('Reglas personalizadas', style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(
            child: RuleList(
              rules: provider.rules,
              onRemove: provider.removeRule,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              child: const Text('Agregar regla de ejemplo'),
              onPressed: () {
                provider.addRule(
                  Rule(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    name: 'Ejemplo',
                    sender: 'ejemplo@gmail.com',
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
