import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatelessWidget {
  final ValueChanged<int> onSelectTab;

  const DashboardPage({super.key, required this.onSelectTab});

  @override
  Widget build(BuildContext context) {
    const appBarBlue = Color.fromARGB(255, 70, 75, 80);

    final cards = [
      ('Arithmetic', Icons.calculate, 1),
      ('Area of Circle', Icons.circle_outlined, 2),
      ('Simple Interest', Icons.percent, 3),
      ('Student Details', Icons.group, 4),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: true,
        backgroundColor: appBarBlue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: cards.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.92,
          ),
          itemBuilder: (context, index) {
            final (title, icon, tabIndex) = cards[index];
            return Material(
              color: const Color(0xFFF5F6F8),
              borderRadius: BorderRadius.circular(18),
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () => onSelectTab(tabIndex),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, size: 42, color: appBarBlue),
                    const SizedBox(height: 14),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
