import 'package:flutter/material.dart';
import '../models/subject.dart';
import '../models/grade.dart';
import '../models/grade_type.dart';
import '../widgets/subject_card.dart';
import 'subject_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Subject> _subjects = [];

  @override
  void initState() {
    super.initState();
    _subjects.addAll([
      Subject(
        id: 1,
        name: 'Mathematics',
        icon: '📘',
        grades: [
          Grade(
            id: 1,
            score: 95,
            type: GradeType.exam,
            description: 'Midterm Exam',
            date: DateTime.now(),
          ),
          Grade(
            id: 2,
            score: 88,
            type: GradeType.quiz,
            description: 'Quiz 3',
            date: DateTime.now(),
          ),
          Grade(
            id: 3,
            score: 91,
            type: GradeType.homework,
            description: 'Algebra Homework',
            date: DateTime.now(),
          )
        ]
      ),

      Subject(
        id: 2,
        name: 'Programming',
        icon: '💻',
        grades: [
          Grade(
            id: 4,
            score: 100,
            type: GradeType.project,
            description: 'Flutter App',
            date: DateTime.now(),
          ),
          Grade(
            id: 5,
            score: 92,
            type: GradeType.exam,
            description: 'Dart Test',
            date: DateTime.now(),
          ),
          Grade(
            id: 6,
            score: 85,
            type: GradeType.quiz,
            description: 'OOP Quiz',
            date: DateTime.now(),
          )
        ]
      ),

      Subject(
        id: 3,
        name: 'Physics',
        icon: '📗',
        grades: [
          Grade(
            id: 7,
            score: 78,
            type: GradeType.exam,
            description: 'Mechanics Exam',
            date: DateTime.now(),
          ),
          Grade(
            id: 8,
            score: 82,
            type: GradeType.homework,
            description: 'Lab Report',
            date: DateTime.now(),
          ),
          Grade(
            id: 9,
            score: 75,
            type: GradeType.quiz,
            description: 'Electricity Quiz',
            date: DateTime.now(),
          )
        ]
      )
    ]);
  }

  double get _overallAverage {
    if (_subjects.isEmpty) return 0.0;
    final sum = _subjects.fold(0.0, (sum, s) => sum + s.average);
    return sum / _subjects.length;
  }

  Map<String, int> get _statistics {
    final stats = {'Excellent': 0, 'Good': 0, 'Satisfactory': 0, 'Poor': 0};
    for (final subject in _subjects) {
      for (final grade in subject.grades) {
        stats[grade.status] = (stats[grade.status] ?? 0) + 1;
      }
    }
    return stats;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Grades'),
        backgroundColor: Colors.redAccent,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: Colors.blue[50],
            child: Column(
              children: [
                Text(
                  'Overall Average',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),

                Text(
                  _overallAverage.toStringAsFixed(1),
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (int i = 0; i < 5; i++)
                      Icon(
                        i < (_overallAverage / 20).round()
                            ? Icons.star
                            : Icons.star_border,
                        color: Colors.amber,
                      ),
                  ],
                ),

                Text(
                  _overallAverage >= 90
                      ? 'Excellent'
                      : _overallAverage >= 75
                      ? 'Good'
                      : _overallAverage >= 60
                      ? 'Satisfactory'
                      : 'Poor',
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        'Excellent',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      Text(
                        '${_statistics['Excellent']}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Icon(Icons.star, color: Colors.green),
                    ],
                  ),
                ),

                Expanded(
                  child: Column(
                    children: [
                      Text(
                        'Good',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      Text(
                        '${_statistics['Good']}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Icon(Icons.thumb_up, color: Colors.orange),
                    ],
                  ),
                ),

                Expanded(
                  child: Column(
                    children: [
                      Text(
                        'Satisfactory',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      Text(
                        '${_statistics['Satisfactory']}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Icon(Icons.check_circle, color: Colors.blue),
                    ],
                  ),
                ),

                Expanded(
                  child: Column(
                    children: [
                      Text(
                        'Poor',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      Text(
                        '${_statistics['Poor']}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Icon(Icons.warning, color: Colors.red),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Subjects',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: _subjects.length,
              itemBuilder: (context, index) {
                return SubjectCard(
                  subject: _subjects[index],
                  onTap: () =>
                      _navigateToSubjectDetails(_subjects[index]),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddSubjectDialog,
        child: const Icon(Icons.add),
      ),
    );
  }

  // TODO: Крок 4
  void _showAddSubjectDialog() {
    final nameController = TextEditingController();
    final iconController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Subject'),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Subject name',
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: iconController,
                decoration: const InputDecoration(
                  labelText: 'Emoji icon',
                ),
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  _subjects.add(
                    Subject(
                      id: _subjects.length + 1,
                      name: nameController.text,
                      icon: iconController.text,
                      grades: [],
                    ),
                  );
                });

                Navigator.pop(context);
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  // TODO: Крок 5
  void _navigateToSubjectDetails(Subject subject) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SubjectDetailsScreen(subject: subject),
      ),
    );
  }
}