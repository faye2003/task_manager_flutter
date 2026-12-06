import 'package:flutter/material.dart';
import 'package:gestionnary_task/widgets/task_form_add.dart';
import 'package:gestionnary_task/widgets/task_form_update.dart';
import 'package:gestionnary_task/widgets/task_list.dart';
import '../widgets/task_filter.dart';

class Task {
  final int id;
  String title;
  String description;
  String statut;
  bool propriety;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.statut,
    this.propriety = false,
  });
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  final List<Task> _tasks = [];

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  final TextEditingController _searchText = TextEditingController();
  String _searchQuery = "";
  String _selectedFilter = "Toutes";

  @override
  void initState() {
    super.initState();
    _searchText.addListener(() {
      setState(() {
        _searchQuery = _searchText.text;
      });
    });
  }

  @override
  void dispose() {
    _searchText.dispose();
    super.dispose();
  }

  void handleFilterChanged(String filter) {
    setState(() {
      _selectedFilter = filter;
    });

    debugPrint("Filtre sélectionné : $_selectedFilter");
  }

  // 3. Fonctions de manipulation des données (à transmettre aux enfants)
  void _addTask(String title) {
    if (title.trim().isEmpty) return;
    setState(() {
      _tasks.add(
        Task(id: _tasks.length + 1, title: title, description: '', statut: ''),
      );
    });
  }

  void _toggleTaskStatus(int globalIndex) {
    setState(() {
      _tasks[globalIndex].propriety = !_tasks[globalIndex].propriety;
    });
  }

  Future<void> _openAddPage() async {
    final result = await Navigator.push<Task>(
      context,
      MaterialPageRoute<Task>(
        builder: (context) => const AddTask(onAddTask: 'Ajouter une tâche'),
      ),
    );

    if (result != null) {
      setState(() {
        // Ajouter les données à ta liste
        _tasks.add(result);
      });
    }
  }

  // On your main/list page
  Future<void> _navigateToEditTask(Task taskToEdit, int index) async {
    final updatedTask = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EditTask(task: taskToEdit)),
    );

    // Check if a result was returned
    if (updatedTask != null && updatedTask is Task) {
      setState(() {
        // Option A: Update by index if known
        _tasks[index] = updatedTask;
      });
    }
  }

  // Méthode pour supprimer une tâche
  Future<void> _deleteTask(int index) async {
    // Récupérer le titre de tâche à supprimer
    final result = _tasks[index].title;
    // Réécupérer la liste des tâches
    final tasks = _tasks;
    // vérifier si le tâche existe == le titre n'est pas null
    if (result != null) {
      setState(() {
        tasks.removeWhere((tasks) => tasks.title == result);
      });
    }
  }

  void _filterTask() {
    final lowerQuery = _searchText.text.toLowerCase();
    setState(() {
      _tasks.where((task) {
        final title = task.title.toString().toLowerCase();
        return title.contains(lowerQuery);
      }).toList();
    });
  }

  // 4. Logique de filtrage (Calculée dynamiquement à chaque reconstruction)
  List<Task> get _filteredTasks {
    // print("Bonjourssds");
    return _tasks.where((task) {
      // Étape 1 : Filtre par texte recherché;
      final matchesSearch = task.title.toLowerCase().contains(
        _searchText.text.toLowerCase(),
      );

      // Étape 2 : Filtre par statut sélectionné
      bool matchesFilter = true;
      if (_selectedFilter == "Actives") {
        matchesFilter = !task.propriety;
      }
      if (_selectedFilter == "Complétées") matchesFilter = task.propriety;

      return matchesSearch && matchesFilter;
    }).toList();
  }

  List<Task> filterTask(bool Function(Task) condition) {
    return _tasks.where(condition).toList();
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Colors.white,
        elevation: 0,
        // Élimine l'espace par défaut à gauche pour aligner parfaitement l'avatar
        titleSpacing: 16,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: CircleAvatar(
            radius: 18,
            backgroundColor: Theme.of(context).colorScheme.onSecondary,
            // backgroundImage: const NetworkImage('https://unsplash.com'),
          ),
        ), // Espace entre l'avatar et la barre de recherche
        title: SizedBox(
          height: 40,
          child: SearchBar(
            controller: _searchText,
            onSubmitted: (_) => _filterTask,
            hintText: 'Recherche',
            hintStyle: WidgetStateProperty.all(
              TextStyle(color: Colors.grey[600], fontSize: 15),
            ),
            backgroundColor: WidgetStateProperty.all(
              Theme.of(context).colorScheme.onSecondary,
              // const Color(0xFFEDF3F8)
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
      body: Column(
        children: [
          SizedBox(height: 5),
          TaskFilter(onFilterChanged: handleFilterChanged),
          SizedBox(height: 5),

          Expanded(
            // Center is a layout widget. It takes a single child and positions it
            // in the middle of the parent.
            child: ListTask(
              tasks: _filteredTasks,
              openAddPage: _openAddPage,
              onToggleStatus: (taskInFilteredList) {
                // Retrouver l'index dans la liste principale pour modifier la bonne tâche
                final globalIndex = _tasks.indexOf(taskInFilteredList);
                if (globalIndex != -1) {
                  _toggleTaskStatus(globalIndex);
                }
              },
              deleteTask: _deleteTask,
              navigateToEditTask: _navigateToEditTask,
            ),
          ),
        ],
      ),
    );
  }
}