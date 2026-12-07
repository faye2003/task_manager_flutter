import 'package:flutter/material.dart';
import 'package:gestionnary_task/pages/tests/new.dart';

class TaskList extends StatelessWidget {
  final List<Task> tasks; // Reçoit uniquement les tâches à afficher
  final Function(Task) onToggleStatus; // Callback pour notifier le changement de statut

  const TaskList({
    super.key, 
    required this.tasks, 
    required this.onToggleStatus
  });

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const Center(child: Text('Aucune tâche trouvée.'));
    }

    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return ListTile(
          title: Text(
            task.title,
            style: TextStyle(
              decoration: task.isCompleted ? TextDecoration.lineThrough : null,
            ),
          ),
          trailing: Checkbox(
            value: task.isCompleted,
            onChanged: (_) => onToggleStatus(task),
          ),
        );
      },
    );
  }
}
