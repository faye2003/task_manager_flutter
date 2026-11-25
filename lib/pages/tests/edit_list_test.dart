import 'package:flutter/material.dart';
// --- WIDGETS ENFANTS ---

class EditList extends StatelessWidget {
  final Function(String) onAddTask; // Callback pour envoyer la nouvelle tâche au parent

  const EditList({super.key, required this.onAddTask});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(hintText: 'Nouvelle tâche...'),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              onAddTask(controller.text);
              controller.clear(); // Vide le champ local après l'ajout
            },
          ),
        ],
      ),
    );
  }
}