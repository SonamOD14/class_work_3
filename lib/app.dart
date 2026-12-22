import 'package:material_ui/material_ui.dart';
import 'bottom_pages/area_of_circle_page.dart';
import 'bottom_pages/arithmetic_page.dart';
import 'bottom_pages/simple_interest_page.dart';
import 'bottom_pages/student_details_page.dart';
import 'pages/dashboard_page.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  int _selectedIndex = 0;

  void _openTab(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final tabs = <Widget>[
      DashboardPage(onSelectTab: _openTab),
      const ArithmeticPage(),
      const AreaOfCirclePage(),
      const SimpleInterestPage(),
      const StudentDetailsPage(),
    ];

    return MaterialApp(
      title: 'Class Work 3',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 78, 86, 93)),
        useMaterial3: true,
      ),
      home: Scaffold(
        body: tabs[_selectedIndex],
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _openTab,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.grid_view), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.calculate), label: 'Arithmetic'),
            NavigationDestination(icon: Icon(Icons.circle_outlined), label: 'Area'),
            NavigationDestination(icon: Icon(Icons.percent), label: 'Interest'),
            NavigationDestination(icon: Icon(Icons.group), label: 'Students'),
          ],
        ),
      ),
    );
  }
}
