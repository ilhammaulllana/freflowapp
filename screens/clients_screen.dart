import 'package:flutter/material.dart';
import '../widgets/client_card.dart';

class ClientsScreen extends StatelessWidget {
  const ClientsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clients'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.add), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ClientCard(name: 'Nexus Systems Inc.', email: 'tech@nexus.com', status: '2 Active Projects', color: Colors.teal),
          ClientCard(name: 'SoleSoul Footwear', email: 'hello@solesoul.com', status: '1 Active Project', color: Colors.indigo),
          ClientCard(name: 'Global Logistics', email: 'contact@global-logistics.com', status: 'No active projects', color: Colors.grey),
        ],
      ),
    );
  }
}
