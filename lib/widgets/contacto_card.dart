import 'package:flutter/material.dart';
import '../models/contacto.dart';
import 'info_row.dart';

const _kAvatarColors = [
  Color(0xFF1A73E8),
  Color(0xFF34A853),
  Color(0xFFEA4335),
  Color(0xFFFBBC04),
  Color(0xFF9C27B0),
  Color(0xFF00BCD4),
];

class ContactoCard extends StatefulWidget {
  final Contacto contacto;
  final VoidCallback onRemover;

  const ContactoCard({
    super.key,
    required this.contacto,
    required this.onRemover,
  });

  @override
  State<ContactoCard> createState() => _ContactoCardState();
}

class _ContactoCardState extends State<ContactoCard> {
  bool _expanded = false;

  Color get _avatarColor =>
      _kAvatarColors[widget.contacto.id.hashCode % _kAvatarColors.length];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final c = widget.contacto;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          ListTile(
            contentPadding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
            leading: CircleAvatar(
              backgroundColor: _avatarColor,
              radius: 24,
              child: Text(
                c.iniciais,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
            ),
            title: Text(
              c.nomeCompleto,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
            subtitle: Text(
              c.profissao,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    _expanded
                        ? Icons.expand_less_rounded
                        : Icons.expand_more_rounded,
                    color: scheme.primary,
                  ),
                  onPressed: () => setState(() => _expanded = !_expanded),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    color: Colors.red,
                  ),
                  onPressed: widget.onRemover,
                ),
              ],
            ),
            onTap: () => setState(() => _expanded = !_expanded),
          ),

          // Detalhes expansíveis
          if (_expanded) ...[
            const Divider(height: 1, indent: 16, endIndent: 16),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Column(
                children: [
                  InfoRow(
                    icon: Icons.email_outlined,
                    label: 'Email',
                    value: c.email,
                  ),
                  const SizedBox(height: 8),
                  InfoRow(
                    icon: Icons.phone_outlined,
                    label: 'Contacto',
                    value: c.contacto,
                  ),
                  const SizedBox(height: 8),
                  InfoRow(
                    icon: Icons.cake_outlined,
                    label: 'Idade',
                    value: '${c.idade} anos',
                  ),
                  const SizedBox(height: 8),
                  InfoRow(
                    icon: Icons.work_outline_rounded,
                    label: 'Profissão',
                    value: c.profissao,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}