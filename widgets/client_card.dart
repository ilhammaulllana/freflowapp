import 'package:flutter/material.dart';

class ClientCard extends StatelessWidget {
  final String name;
  final String email;
  final String status;
  final Color color;

  const ClientCard({
    super.key,
    required this.name,
    required this.email,
    required this.status,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.withOpacity(0.2)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          foregroundColor: color,
          child: Text(name[0]),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(email),
            const SizedBox(height: 4),
            Text(status, style: TextStyle(color: color, fontWeight: FontWeight.w500)),
          ],
        ),
        trailing: const Icon(Icons.more_vert),
      ),
    );
  }
}
