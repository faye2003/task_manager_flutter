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