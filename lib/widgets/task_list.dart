import 'package:flutter/material.dart';
import 'package:gestionnary_task/models/task.dart';
import 'package:gestionnary_task/pages/home.dart';

enum Actions { delete, edit, share, archive, more }

class ListTask extends StatelessWidget {
  final List<Task> tasks;
  final Function() _openAddPage;
  final Function(Task) onToggleStatus;
  final Function(int) _deleteTask;
  final Function(Task, int) _navigateToEditTask;

  const ListTask({
    super.key,
    required this.tasks,
    required this._openAddPage,
    required this.onToggleStatus,
    required this._deleteTask,
    required this._navigateToEditTask,
  });

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return Scaffold(
        body: Center(child: Text("Aucune tâche trouvée.")),
        floatingActionButton: FloatingActionButton(
          onPressed: _openAddPage,
          child: const Icon(Icons.add),
        ),
      );
    }
    return Scaffold(
      // Corps de la page avec la liste des tâches (à compléter selon vos besoins)
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Builder(
            builder: (context) {
              return ListView.builder(
                itemCount: tasks.length, // Nombre de tâches à afficher
                itemBuilder: (context, index) {
                  final item = tasks[index];
                  return Card(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        ListTile(
                          leading: Checkbox(
                            value: item.propriety,
                            onChanged: (_) => onToggleStatus(item),
                          ),
                          title: Text(
                            item.title,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          subtitle: Text(
                            item.description,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          trailing: PopupMenuButton(
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: Actions.delete,
                                child: Text('Supprimer'),
                                onTap: () {
                                  showDialog<String>(
                                    context: context,
                                    builder: (BuildContext context) =>
                                        AlertDialog(
                                          title: const Text(
                                            'Supprimer la tâche',
                                          ),
                                          content: const Text(
                                            'Êtes-vous sûr de vouloir supprimer cette tâche ?',
                                          ),
                                          actions: <Widget>[
                                            TextButton(
                                              onPressed: () => Navigator.pop(
                                                context,
                                                'Cancel',
                                              ),
                                              child: const Text('Annuler'),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                _deleteTask(index);
                                                Navigator.pop(context, 'OK');
                                                ScaffoldMessenger.of(context)
                                                  ..hideCurrentSnackBar()
                                                  ..showSnackBar(
                                                    SnackBar(
                                                      content: const Text(
                                                        'Tâche supprimée avec succès !',
                                                      ),
                                                      backgroundColor:
                                                          Colors.green,
                                                      behavior: SnackBarBehavior
                                                          .fixed,
                                                      duration: const Duration(
                                                        seconds: 1,
                                                      ),
                                                      // action: SnackBarAction(label: 'Fermer', onPressed: () {}),
                                                    ),
                                                  );
                                              },
                                              child: const Text('Oui'),
                                            ),
                                          ],
                                        ),
                                  );
                                },
                              ),
                              PopupMenuItem(
                                value: Actions.edit,
                                onTap: () => _navigateToEditTask(item, index),
                                child: Text('Modifier'),
                              ),
                              PopupMenuItem(
                                value: Actions.share,
                                onTap: () =>
                                    Navigator.pushNamed(context, '/count'),
                                child: Text('Partager'),
                              ),
                              const PopupMenuItem(
                                value: Actions.archive,
                                child: Text('Archiver'),
                              ),
                              const PopupMenuItem(
                                value: Actions.more,
                                child: Text('Plus'),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: <Widget>[
                            TextButton(
                              child: Text(
                                'DÉTAILS',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              onPressed: () {
                                // Navigator.push(
                                //   context,
                                //   MaterialPageRoute(
                                //     builder: (context) =>
                                //         DetailTaskPage(list: list[index]),
                                //   ),
                                // );
                              },
                            ),
                            const SizedBox(width: 8),
                            TextButton(
                              child: Text(
                                'TERMINER',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              onPressed: () {
                                /* ... */
                              },
                            ),
                            const SizedBox(width: 8),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),

      // Bouton d'action flottant pour ajouter une tâche
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddPage,
        child: const Icon(Icons.add),
      ),
    );
  }
}
