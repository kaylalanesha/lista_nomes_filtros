import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'providers/contacto_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ContactoProvider(),
      child: const RegistroApp(),
    ),
  );
}