import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/contacto.dart';
import '../providers/contacto_provider.dart';
import '../widgets/campo_texto.dart';
import '../widgets/section_label.dart';

class RegistroPage extends StatefulWidget {
  final VoidCallback onGuardado;

  const RegistroPage({super.key, required this.onGuardado});

  @override
  State<RegistroPage> createState() => _RegistroPageState();
}

class _RegistroPageState extends State<RegistroPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomeCtrl = TextEditingController();
  final _apelidoCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _profissaoCtrl = TextEditingController();
  final _idadeCtrl = TextEditingController();
  final _contactoCtrl = TextEditingController();

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _apelidoCtrl.dispose();
    _emailCtrl.dispose();
    _profissaoCtrl.dispose();
    _idadeCtrl.dispose();
    _contactoCtrl.dispose();
    super.dispose();
  }

  void _limpar() {
    _formKey.currentState?.reset();
    for (final ctrl in [
      _nomeCtrl,
      _apelidoCtrl,
      _emailCtrl,
      _profissaoCtrl,
      _idadeCtrl,
      _contactoCtrl,
    ]) {
      ctrl.clear();
    }
  }

  void _submeter() {
    if (!_formKey.currentState!.validate()) return;

    final novo = Contacto(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      nome: _nomeCtrl.text.trim(),
      apelido: _apelidoCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      profissao: _profissaoCtrl.text.trim(),
      idade: int.parse(_idadeCtrl.text.trim()),
      contacto: _contactoCtrl.text.trim(),
    );

    context.read<ContactoProvider>().adicionar(novo);
    _limpar();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${novo.nomeCompleto} registado com sucesso!'),
        backgroundColor: Colors.green.shade700,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
    widget.onGuardado();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Novo Registo',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
        ),
        actions: [
          TextButton.icon(
            onPressed: _limpar,
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: const Text('Limpar'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      scheme.primary,
                      scheme.primary.withOpacity(0.75),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.person_add,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Registo de Contacto',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Preencha todos os campos abaixo',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              const SectionLabel(label: 'Informação Pessoal'),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: CampoTexto(
                      controller: _nomeCtrl,
                      label: 'Nome',
                      icon: Icons.badge_outlined,
                      validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Obrigatório' : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CampoTexto(
                      controller: _apelidoCtrl,
                      label: 'Apelido',
                      icon: Icons.badge_outlined,
                      validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Obrigatório' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              CampoTexto(
                controller: _idadeCtrl,
                label: 'Idade',
                icon: Icons.cake_outlined,
                keyboard: TextInputType.number,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Obrigatório';
                  final n = int.tryParse(v.trim());
                  if (n == null || n < 1 || n > 120) return 'Idade inválida';
                  return null;
                },
              ),
              const SizedBox(height: 14),

              CampoTexto(
                controller: _profissaoCtrl,
                label: 'Profissão',
                icon: Icons.work_outline_rounded,
                validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Obrigatório' : null,
              ),

              const SizedBox(height: 28),

              const SectionLabel(label: 'Contactos'),
              const SizedBox(height: 12),

              CampoTexto(
                controller: _emailCtrl,
                label: 'Email',
                icon: Icons.email_outlined,
                keyboard: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Obrigatório';
                  if (!v.contains('@') || !v.contains('.')) {
                    return 'Email inválido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),

              CampoTexto(
                controller: _contactoCtrl,
                label: 'Contacto (telefone)',
                icon: Icons.phone_outlined,
                keyboard: TextInputType.phone,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Obrigatório';
                  if (v.trim().length < 8) return 'Número muito curto';
                  return null;
                },
              ),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  onPressed: _submeter,
                  icon: const Icon(Icons.save_rounded),
                  label: const Text(
                    'Guardar Registo',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  style: FilledButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}