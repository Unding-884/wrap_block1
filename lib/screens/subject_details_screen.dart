import 'package:flutter/material.dart';
import '../models/subject.dart';
import '../models/grade.dart';
import '../models/grade_type.dart';

class SubjectDetailsScreen extends StatefulWidget {
  final Subject subject;

  const SubjectDetailsScreen({super.key, required this.subject});

  @override
  State<SubjectDetailsScreen> createState() => _SubjectDetailsScreenState();
}

class _SubjectDetailsScreenState extends State<SubjectDetailsScreen> {
  final _scoreController = TextEditingController();
  final _descriptionController = TextEditingController();
  GradeType _selectedType = GradeType.exam;

  void _showAddGradeDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text("Add Grade to ${widget.subject.name}"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: _scoreController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Grade (0-100)",
                      border: OutlineInputBorder()
                    )
                  ),

                  const SizedBox(height: 16),

                  DropdownButton(value: _selectedType,
                      items: GradeType.values.map((type) {
                    return DropdownMenuItem<GradeType>(
                      value: type,
                      child: Text(type.name)
                    );
                  }).toList(),
                      onChanged: (value) => setDialogState(() => _selectedType = value!)),


                  const SizedBox(height: 16),

                  TextField(
                    controller: _descriptionController,
                    decoration: InputDecoration(labelText: "Description")
                  )

                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Cancel')
                ),

                ElevatedButton(
                  onPressed: _addGrade,
                  child: const Text('Add')
                )
              ]
            );
          }
        );
      },
    );
  }

  void _addGrade() {
    final scoreText = _scoreController.text.trim();
    final description = _descriptionController.text.trim();

    // TODO: Валідація
    if (scoreText.isEmpty || description.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final grade = double.tryParse(scoreText);
    if (grade == null || grade < 0 || grade > 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Grade must be between 0 and 100'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final score = double.tryParse(scoreText);
    if (score == null || score < 0 || score > 100) {
      // SnackBar 'Grade must be between 0 and 100'
      return;
    }

    setState(() {
      final newGrade = Grade(id: DateTime.now().millisecondsSinceEpoch,
        score: score,
        type: _selectedType,
        description: description,
        date: DateTime.now(),
      );

      widget.subject.addGrade(newGrade);

      _scoreController.clear();
      _descriptionController.clear();
    });

    Navigator.pop(context);
  }

  void _deleteGrade(int id) {
    setState(() {
      widget.subject.removeGrade(id);
    });

    void _deleteGrade(int id) {
      setState(() {
        widget.subject.removeGrade(id);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Grade deleted'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.subject.name),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Text(
                  widget.subject.icon,
                  style: const TextStyle(fontSize: 48)
                ),
                Text("Average: ${widget.subject.average.toStringAsFixed(1)}",
                  style: const TextStyle(fontSize: 24)
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (int i = 0; i < 5; i++)
                      Icon(i < (widget.subject.average / 20).round() ? Icons.star : Icons.star_border,
                        color: Colors.amber
                      )
                  ]
                ),
                Text(widget.subject.status),
                Text("${widget.subject.grades.length} grades")
              ]
            )
          ),

          const SizedBox(height: 16),

          const Padding(padding: EdgeInsets.all(16),
            child: Text("All Grades")
          ),


          Expanded(
            child: ListView.builder(
              itemCount: widget.subject.grades.length,
              itemBuilder: (context, index) {
                final grade = widget.subject.grades[index];

                return Dismissible(
                  key: Key(grade.id.toString()),
                  direction: DismissDirection.endToStart,
                  onDismissed: (_) => _deleteGrade(grade.id),
                  background: Container(
                    color: Colors.redAccent,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  child: Card(
                    child: ListTile(
                      leading: Icon(grade.type.icon),
                      title: Text(grade.description),
                      subtitle: Text(
                        "${grade.date.day}.${grade.date.month}.${grade.date.year}",
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            grade.score.toStringAsFixed(0),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(grade.type.name),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddGradeDialog,
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _scoreController.dispose();
    super.dispose();
  }
}