import 'package:material_ui/material_ui.dart';
import '../models/student.dart';
import '../widgets/delete_alert_dialog.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({super.key});

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _courseController = TextEditingController();

  final List<Student> _students = [
    const Student(id: '1', name: 'Aarav Sharma', course: 'BSc CSIT'),
    const Student(id: '2', name: 'Priya Thapa', course: 'BIT'),
  ];

  void _addStudent() {
    final name = _nameController.text.trim();
    final course = _courseController.text.trim();
    if (name.isEmpty || course.isEmpty) return;

    setState(() {
      _students.add(
        Student(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: name,
          course: course,
        ),
      );
      _nameController.clear();
      _courseController.clear();
    });
  }

  Future<void> _deleteStudent(Student student) async {
    final confirmed = await showDeleteAlertDialog(
      context: context,
      title: 'Delete Student',
      message: 'Remove ${student.name} from the list?',
    );

    if (!confirmed || !mounted) return;

    setState(() {
      _students.removeWhere((item) => item.id == student.id);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _courseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const appBarBlue = Color.fromARGB(255, 76, 84, 91);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Details'),
        centerTitle: true,
        backgroundColor: appBarBlue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Student name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _courseController,
              decoration: const InputDecoration(
                labelText: 'Course',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _addStudent,
                child: const Text('Add Student'),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _students.isEmpty
                  ? const Center(child: Text('No students left'))
                  : ListView.separated(
                      itemCount: _students.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final student = _students[index];
                        return Card(
                          child: ListTile(
                            title: Text(student.name),
                            subtitle: Text(student.course),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => _deleteStudent(student),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
