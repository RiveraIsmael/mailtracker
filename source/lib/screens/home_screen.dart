import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/gmail_service.dart';
import '../widgets/email_list.dart';
import '../models/email.dart';
import '../providers/app_provider.dart';
import '../services/notification_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GmailService _gmailService = GmailService();
  Map<String, List<Email>> emailsByCategory = {};
  bool loading = false;
  String? error;

  @override
  void initState() {
    super.initState();
    fetchEmails();
  }

  Future<void> fetchEmails() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final categories = ['primary', 'promotions', 'social', 'updates'];
      Map<String, List<Email>> result = {};
      for (var cat in categories) {
        result[cat] = await _gmailService.fetchEmailsByCategory(cat);
      }
      setState(() {
        emailsByCategory = result;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
      });
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('MailTracker')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error != null
              ? Center(child: Text('Error: $error'))
              : RefreshIndicator(
                  onRefresh: fetchEmails,
                  child: ListView(
                    children: emailsByCategory.entries.map((entry) => EmailList(
                      emails: entry.value,
                      category: entry.key,
                      rules: provider.rules,
                      onNotify: (email) async {
                        await NotificationService().sendNotification(
                          'Correo filtrado',
                          'De: ${email.sender}\nAsunto: ${email.subject}',
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Notificación enviada')),
                        );
                      },
                    )).toList(),
                  ),
                ),
      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              title: const Text('Configuración'),
              onTap: () => Navigator.pushNamed(context, '/settings'),
            ),
          ],
        ),
      ),
    );
  }
}
