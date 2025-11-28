import 'package:flutter/material.dart';
import 'package:taskup/models/task_model.dart';

class TaskItem extends StatefulWidget {
  const TaskItem({super.key, required this.taskItem, required this.id});

  final Map<String, dynamic> taskItem;
  final String id;

  @override
  State<TaskItem> createState() => _TaskItemState();
}

class _TaskItemState extends State<TaskItem> {
  late String selectedProgressValue;
  late String selectedDificultyValue;

  @override
  void initState() {
    super.initState();
    selectedProgressValue = widget.taskItem['progress'];
    selectedDificultyValue = widget.taskItem['dificulty'];
  }

  Color _getDifficultyColor() {
    switch (selectedDificultyValue) {
      case 'EASY':
        return Colors.green.shade100;
      case 'MEDIUM':
        return Colors.orange.shade100;
      case 'HARD':
        return Colors.red.shade100;
      default:
        return Colors.grey.shade100;
    }
  }

  Color _getDifficultyBorderColor() {
    switch (selectedDificultyValue) {
      case 'EASY':
        return Colors.green.shade400;
      case 'MEDIUM':
        return Colors.orange.shade400;
      case 'HARD':
        return Colors.red.shade400;
      default:
        return Colors.grey.shade400;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        width: 320,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _getDifficultyBorderColor(),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header com badge de dificuldade
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _getDifficultyColor(),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(14),
                  topRight: Radius.circular(14),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      widget.taskItem['title'] ?? 'Sem título',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: _getDifficultyBorderColor()),
                    ),
                    child: Text(
                      selectedDificultyValue,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: _getDifficultyBorderColor(),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Descrição
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                widget.taskItem['description'] ?? 'Sem descrição',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                  height: 1.4,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // Dropdowns lado a lado
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  // Progress Dropdown
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedProgressValue,
                          isExpanded: true,
                          icon: Icon(Icons.arrow_drop_down, color: Colors.grey.shade600),
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade800,
                            fontWeight: FontWeight.w500,
                          ),
                          items: [
                            DropdownMenuItem(
                              value: Progress.TODO.name,
                              child: Text('📋 To Do'),
                            ),
                            DropdownMenuItem(
                              value: Progress.STARTED.name,
                              child: Text('⚡ Started'),
                            ),
                            DropdownMenuItem(
                              value: Progress.DONE.name,
                              child: Text('✅ Done'),
                            ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              selectedProgressValue = value!;
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  
                  // Difficulty Dropdown (compacto)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: selectedDificultyValue,
                        icon: Icon(Icons.arrow_drop_down, color: Colors.grey.shade600, size: 20),
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade800,
                          fontWeight: FontWeight.w500,
                        ),
                        items: [
                          DropdownMenuItem(
                            value: Dificulty.EASY.name,
                            child: Text('🟢'),
                          ),
                          DropdownMenuItem(
                            value: Dificulty.MEDIUM.name,
                            child: Text('🟠'),
                          ),
                          DropdownMenuItem(
                            value: Dificulty.HARD.name,
                            child: Text('🔴'),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            selectedDificultyValue = value!;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}