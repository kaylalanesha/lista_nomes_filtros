import 'package:flutter/foundation.dart';
import '../models/contacto.dart';

class ContactoProvider extends ChangeNotifier {
  final List<Contacto> _contactos = [];

  List<Contacto> get contactos => List.unmodifiable(_contactos);

  int get total => _contactos.length;

  List<Contacto> filtrar(String query) {
    if (query.trim().isEmpty) return contactos;
    return _contactos.where((c) => c.matchesQuery(query)).toList();
  }

  void adicionar(Contacto contacto) {
    _contactos.add(contacto);
    notifyListeners();
  }

  void remover(String id) {
    _contactos.removeWhere((c) => c.id == id);
    notifyListeners();
  }
}