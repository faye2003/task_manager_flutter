import 'package:flutter/material.dart';
import 'package:gestionnary_task/pages/add_task.dart';
import 'package:gestionnary_task/pages/edit.dart';
import 'package:gestionnary_task/pages/list_task.dart';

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

  List<Task> _filterListTasks = [];
  final TextEditingController _searchText = TextEditingController();
  String _searchQuery = "";
  String _selectedFilter = "Toutes";

  @override
  void initState() {
    super.initState();
    _filterListTasks = _tasks;
    _searchText.addListener(_filterTask);
  }

  @override
  void dispose() {
    _searchText.dispose();
    super.dispose();
  }

  void _filterTask() {
    final lowerQuery = _searchText.text.toLowerCase();
    setState(() {
      _filterListTasks = _tasks.where((task) {
        final title = task.title.toString().toLowerCase();
        return title.contains(lowerQuery);
      }).toList();
    });
  }

   // 3. Fonctions de manipulation des données (à transmettre aux enfants)
  void _addTask(String title) {
    if (title.trim().isEmpty) return;
    setState(() {
      _tasks.add(Task(
        id: _tasks.length + 1,
        title: title,
        description: '',
        statut: '',
      ));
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
        _filterListTasks.add(result);
      });
    }
  }

  // On your main/list page
  Future<void> _navigateToEditTask(
    Task taskToEdit,
    int index,
  ) async {
    final updatedTask = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EditTask(task: taskToEdit)),
    );

    // Check if a result was returned
    if (updatedTask != null && updatedTask is Task) {
      setState(() {
        // Option A: Update by index if known
        _filterListTasks[index] = updatedTask;
      });
    }
  }

  // Méthode pour supprimer une tâche
  Future<void> _deleteTask(int index) async {
    // Récupérer le titre de tâche à supprimer
    final result = _filterListTasks[index].title;
    // Réécupérer la liste des tâches
    final tasks = _filterListTasks;
    // vérifier si le tâche existe == le titre n'est pas null
    if (result != null) {
      setState(() {
        tasks.removeWhere((tasks) => tasks.title == result);
      });
    }
  }

  List<Task> searchTask(String query) {
    final lowerQuery = query.toLowerCase();
    return _tasks.where((task) {
      final title = task.title.toString().toLowerCase();
      return title.contains(lowerQuery);
    }).toList();
  }

  List<Task> filterTask(
    bool Function(Task) condition,
  ) {
    return _tasks.where(condition).toList();
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Gestion de Tâches'),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: ListTask(
          tasks: _tasks, 
          openAddPage: _openAddPage, 
          onToggleStatus: (taskInFilteredList) {
            // Retrouver l'index dans la liste principale pour modifier la bonne tâche
            final globalIndex = _tasks.indexOf(taskInFilteredList);
            if (globalIndex != -1) {
              _toggleTaskStatus(globalIndex);
            }
          }, 
          filterTask: _filterTask, 
          deleteTask: _deleteTask, 
          navigateToEditTask: _navigateToEditTask
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: _incrementCounter,
      //   tooltip: 'Increment',
      //   child: const Icon(Icons.add),
      // ),
    );
  }
}
