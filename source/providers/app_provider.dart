import 'package:flutter/material.dart';
import '../models/rule.dart';

class AppProvider extends ChangeNotifier {
  bool isDarkMode = false;
  bool autoDeleteEnabled = true;
  List<Rule> rules = [];

  void toggleDarkMode() {
    isDarkMode = !isDarkMode;
    notifyListeners();
  }

  void toggleAutoDelete(bool value) {
    autoDeleteEnabled = value;
    notifyListeners();
  }

  void addRule(Rule rule) {
    rules.add(rule);
    notifyListeners();
  }

  void removeRule(String id) {
    rules.removeWhere((r) => r.id == id);
    notifyListeners();
  }
}
