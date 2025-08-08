import 'package:flutter/material.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // NOTE: Add Firebase.initializeApp() and notification init here if you've added configs.
  runApp(const PremiumApp());
}
