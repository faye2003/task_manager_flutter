import 'package:flutter/material.dart';
import 'package:gestionnary_task/pages/tests/edit_list_test.dart';
import 'package:gestionnary_task/pages/tests/tast_list_test.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    )
  );
}

// Modèle de tâche simple
class Task {
  String title;
  bool isCompleted;
  Task({required this.title, this.isCompleted = false});
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 1. Source de vérité : Liste principale de toutes les tâches
  final List<Task> _allTasks = [];

  // 2. Gestion de la recherche et des filtres
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";
  String _selectedFilter = "Toutes"; // Options : "Toutes", "Actives", "Complétées"

  @override
  void initState() {
    super.initState();
    // On écoute les changements du champ de recherche en temps réel
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    // Libération du contrôleur pour éviter les fuites de mémoire
    _searchController.dispose();
    super.dispose();
  }

  // 3. Fonctions de manipulation des données (à transmettre aux enfants)
  void _addTask(String title) {
    if (title.trim().isEmpty) return;
    setState(() {
      _allTasks.add(Task(title: title));
    });
  }

  void _toggleTaskStatus(int globalIndex) {
    setState(() {
      _allTasks[globalIndex].isCompleted = !_allTasks[globalIndex].isCompleted;
    });
  }

  // 4. Logique de filtrage (Calculée dynamiquement à chaque reconstruction)
  List<Task> get _filteredTasks {
    return _allTasks.where((task) {
      // Étape 1 : Filtre par texte recherché
      final matchesSearch = task.title.toLowerCase().contains(_searchQuery.toLowerCase());
      
      // Étape 2 : Filtre par statut sélectionné
      bool matchesFilter = true;
      if (_selectedFilter == "Actives") matchesFilter = !task.isCompleted;
      if (_selectedFilter == "Complétées") matchesFilter = task.isCompleted;

      return matchesSearch && matchesFilter;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    // Calcul du count (Tâches filtrées ou total, selon vos préférences)
    final int taskCount = _filteredTasks.length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Mes Tâches ($taskCount)'), // Affichage du count dans la barre supérieure
      ),
      body: Column(
        children: [
          // Barre de recherche intégrée directement ou passée à un composant
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: 'Rechercher une tâche...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          
          // Sélecteur de filtres rapide
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: ["Toutes", "Actives", "Complétées"].map((filter) {
              return ChoiceChip(
                label: Text(filter),
                selected: _selectedFilter == filter,
                onSelected: (selected) {
                  if (selected) {
                    setState(() => _selectedFilter = filter);
                  }
                },
              );
            }).toList(),
          ),

          // Enfant 1 : Formulaire d'ajout (EditList)
          EditList(onAddTask: _addTask),

          const Divider(),

          // Enfant 2 : Affichage de la liste (TaskList)
          Expanded(
            child: TaskList(
              tasks: _filteredTasks,
              onToggleStatus: (taskInFilteredList) {
                // Retrouver l'index dans la liste principale pour modifier la bonne tâche
                final globalIndex = _allTasks.indexOf(taskInFilteredList);
                if (globalIndex != -1) {
                  _toggleTaskStatus(globalIndex);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}