import '../models/email.dart';
import 'auth_service.dart';
import 'package:http/http.dart' as http;

class GmailService {
  final AuthService _authService = AuthService();

  Future<List<Email>> fetchEmailsByCategory(String category) async {
    final token = await _authService.getAccessToken();
    if (token == null) throw Exception('No access token');
    final response = await http.get(
      Uri.parse('https://gmail.googleapis.com/gmail/v1/users/me/messages?q=category:$category'),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response.statusCode == 200) {
  // TODO: Implement parsing of messages list and fetch details per id
      return [];
    } else {
      throw Exception('Failed to fetch emails');
    }
  }

  Future<void> moveToTrash(String emailId) async {
    final token = await _authService.getAccessToken();
    if (token == null) throw Exception('No access token');
    await http.post(
      Uri.parse('https://gmail.googleapis.com/gmail/v1/users/me/messages/$emailId/trash'),
      headers: {'Authorization': 'Bearer $token'},
    );
  }
}
