import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final TextEditingController _firstController = TextEditingController();
  final TextEditingController _secondController = TextEditingController();
  double? _result;
  String? _error;

  void _calculate(String operation) {
    final first = double.tryParse(_firstController.text.trim());
    final second = double.tryParse(_secondController.text.trim());

    if (first == null || second == null) {
      setState(() {
        _result = null;
        _error = 'Enter two valid numbers';
      });
      return;
    }

    if (operation == '/' && second == 0) {
      setState(() {
        _result = null;
        _error = 'Cannot divide by zero';
      });
      return;
    }

    double value;
    switch (operation) {
      case '+':
        value = first + second;
      case '-':
        value = first - second;
      case '*':
        value = first * second;
      case '/':
        value = first / second;
      default:
        return;
    }

    setState(() {
      _error = null;
      _result = value;
    });
  }

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const appBarBlue = Color.fromARGB(255, 81, 89, 96);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Arithmetic'),
        centerTitle: true,
        backgroundColor: appBarBlue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _firstController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
              decoration: const InputDecoration(
                labelText: 'First number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _secondController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
              decoration: const InputDecoration(
                labelText: 'Second number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ElevatedButton(onPressed: () => _calculate('+'), child: const Text('+')),
                ElevatedButton(onPressed: () => _calculate('-'), child: const Text('-')),
                ElevatedButton(onPressed: () => _calculate('*'), child: const Text('×')),
                ElevatedButton(onPressed: () => _calculate('/'), child: const Text('÷')),
              ],
            ),
            const SizedBox(height: 24),
            if (_error != null)
              Text(_error!, style: const TextStyle(color: Colors.red, fontSize: 16))
            else if (_result != null)
              Text(
                'Result: $_result',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}
