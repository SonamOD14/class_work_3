import 'dart:math';
import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final TextEditingController _radiusController = TextEditingController();
  double? _area;
  String? _error;

  void _calculateArea() {
    final radius = double.tryParse(_radiusController.text.trim());

    if (radius == null || radius < 0) {
      setState(() {
        _area = null;
        _error = 'Enter a valid non-negative radius';
      });
      return;
    }

    setState(() {
      _error = null;
      _area = pi * radius * radius;
    });
  }

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const appBarBlue = Color.fromARGB(255, 70, 78, 85);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Area of Circle'),
        centerTitle: true,
        backgroundColor: appBarBlue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _radiusController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Radius (r)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calculateArea,
              child: const Text('Calculate Area'),
            ),
            const SizedBox(height: 24),
            if (_error != null)
              Text(_error!, style: const TextStyle(color: Colors.red, fontSize: 16))
            else if (_area != null)
              Text(
                'Area: ${_area!.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}
