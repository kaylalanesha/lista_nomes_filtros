import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:registro_app/ui/listagem.dart';
import 'package:registro_app/ui/registro.dart' show RegistroPage;
import '../providers/contacto_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final total = context.watch<ContactoProvider>().total;

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          RegistroPage(
            onGuardado: () => setState(() => _currentIndex = 1),
          ),
          const Listagem(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
        destinations: [
          NavigationDestination(
            icon: Icon(
              _currentIndex == 0
                  ? Icons.person_add
                  : Icons.person_add_outlined,
            ),
            label: 'Registar',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: total > 0,
              label: Text('$total'),
              child: Icon(
                _currentIndex == 1
                    ? Icons.people
                    : Icons.people_outline,
              ),
            ),
            label: 'Listagem',
          ),
        ],
      ),
    );
  }
}