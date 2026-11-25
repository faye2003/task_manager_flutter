import 'package:flutter/material.dart';
import 'package:gestionnary_task/pages/home.dart';

enum Actions { delete, edit, share, archive, more }

class ListTask extends StatelessWidget {
  final List<Task> tasks;
  final Function() _openAddPage;
  final Function(Task) onToggleStatus;
  final Function() _filterTask;
  final Function(int) _deleteTask;
  final Function(Task, int) _navigateToEditTask;

  const ListTask({
    super.key,
    required this.tasks,
    required this._openAddPage,
    required this.onToggleStatus,
    required this._filterTask,
    required this._deleteTask,
    required this._navigateToEditTask,
  });

  @override
  Widget build(BuildContext context) {
    final TextEditingController _searchText = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        // Élimine l'espace par défaut à gauche pour aligner parfaitement l'avatar
        titleSpacing: 16,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: CircleAvatar(
            radius: 18,
            backgroundColor: Colors.grey[300],
            backgroundImage: const NetworkImage('https://unsplash.com'),
          ),
        ),// Espace entre l'avatar et la barre de recherche
        title: SizedBox(
          height: 40,
          child: SearchBar(
            controller: _searchText,
            hintText: 'Recherche',
            hintStyle: WidgetStateProperty.all(
              TextStyle(color: Colors.grey[600], fontSize: 15),
            ),
            backgroundColor: WidgetStateProperty.all(
              const Color(0xFFEDF3F8),
            ), // Fond bleuté/gris LinkedIn
            elevation: WidgetStateProperty.all(0),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  12.0,
                ), // Coins légèrement arrondis typiques de LinkedIn
              ),
            ),
            leading: Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Icon(Icons.search, color: Colors.grey[700], size: 20),
            ),
            trailing: [
              IconButton(
                icon: Icon(
                  Icons.qr_code_scanner,
                  color: Colors.grey[700],
                  size: 20,
                ),
                onPressed: () {
                  // Action pour scanner un QR code
                },
              ),
            ],
            onTap: () {
              // Ouvrir l'historique ou la page complète de recherche
            },
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.chat_bubble_outline,
              color: Color(0xFF5E5E5E),
            ),
            onPressed: () {
              // Action de messagerie
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      // appBar: AppBar(
      //   elevation: 4,
      //   title: SearchBar(
      //     controller: _searchText,
      //     onSubmitted: (_) => _filterTask(),
      //     hintText: 'Rechercher une technologie...',
      //     hintStyle: WidgetStateProperty.all(
      //       const TextStyle(color: Colors.grey),
      //     ),
      //     leading: const Icon(Icons.search, color: Colors.blueAccent),
      //     trailing: [
      //       if (_searchText.text.isNotEmpty)
      //         IconButton(
      //           icon: const Icon(Icons.clear),
      //           onPressed: () => _searchText.clear(),
      //         ),
      //     ],
      // padding: const WidgetStatePropertyAll<EdgeInsets>(
      //   EdgeInsets.symmetric(horizontal: 16.0),
      // ),
      // elevation: WidgetStateProperty.all(2.0),
      // backgroundColor: WidgetStateProperty.all(Colors.white),
      // shape: WidgetStateProperty.all(
      //   RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      // ),
      // ),
      // title: TextField(
      //   controller: _searchText,
      //   onSubmitted: (_) => _filterTask(),
      //   decoration: InputDecoration(
      //     labelText: 'Rechercher une tâche',
      //     border: OutlineInputBorder(
      //       borderRadius: BorderRadius.all(Radius.circular(20)),
      //       borderSide: BorderSide(
      //         color: Theme.of(context).colorScheme.onSecondary,
      //       ),
      //     ),
      //     prefixIcon: Icon(Icons.search),
      //   ),
      // ),
      //   leading: IconButton(
      //     icon: const Icon(Icons.arrow_back),
      //     onPressed: () {
      //       Navigator.pop(context);
      //     },
      //   ),
      //   actions: [
      //     IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
      //     IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
      //   ],
      // ),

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
                          leading: Icon(Icons.check_circle_outline),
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
                                                  // .showSnackBar(
                                                  //   SnackBar(
                                                  //     content: const Text(
                                                  //       'Tâche supprimée !',
                                                  //     ),
                                                  //     action: SnackBarAction(
                                                  //       label: 'Fermer',
                                                  //       onPressed: () {},
                                                  //     ),
                                                  //   ),
                                                  // );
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
                                                        seconds: 3,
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
                              const PopupMenuItem(
                                value: Actions.share,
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
