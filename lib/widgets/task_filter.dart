import 'package:flutter/material.dart';

class TaskFilter extends StatefulWidget {
  const TaskFilter({super.key, required this.onFilterChanged});
  final ValueChanged<String> onFilterChanged;

  @override
  State<TaskFilter> createState() => _StateTaskFilter();
}

class _StateTaskFilter extends State<TaskFilter> {
  String selectedFilter = "Toutes";

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: ["Toutes", "Actives", "Complétées"].map((filter) {
        return ChoiceChip(
          label: Text(filter),
          selected: selectedFilter == filter,
          onSelected: (selected) {
            if (selected) {
              setState(() => selectedFilter = filter);
              widget.onFilterChanged(filter);
            }
            
          },
        );
      }).toList(),
    );
  }
}
