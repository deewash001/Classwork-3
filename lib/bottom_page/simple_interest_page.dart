import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final TextEditingController principalController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController rateController = TextEditingController();

  double result = 0;

  final _gap = const SizedBox(height: 10);
  final _globalKey = GlobalKey<FormState>();

  String? _validateNonNegativeNumber(String? value, String emptyMessage) {
    if (value == null || value.trim().isEmpty) {
      return emptyMessage;
    }
    final parsed = double.tryParse(value.trim());
    if (parsed == null || !parsed.isFinite) {
      return 'Please enter a valid number';
    }
    if (parsed < 0) {
      return 'Value cannot be negative';
    }
    return null;
  }

  @override
  void dispose() {
    principalController.dispose();
    timeController.dispose();
    rateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: ColoredBox(
        color: Colors.amber.shade100,
        child: Form(
          key: _globalKey,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TextFormField(
                    controller: principalController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Enter Principal Amount',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) => _validateNonNegativeNumber(
                      value,
                      'Please enter principal amount',
                    ),
                  ),
                  _gap,
                  TextFormField(
                    controller: timeController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Enter Time (Years)',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) =>
                        _validateNonNegativeNumber(value, 'Please enter time'),
                  ),
                  _gap,
                  TextFormField(
                    controller: rateController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Enter Rate (%)',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) =>
                        _validateNonNegativeNumber(value, 'Please enter rate'),
                  ),
                  _gap,
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        if (_globalKey.currentState!.validate()) {
                          final principal = double.parse(
                            principalController.text.trim(),
                          );
                          final time = double.parse(timeController.text.trim());
                          final rate = double.parse(rateController.text.trim());
                          setState(() {
                            result = (principal * time * rate) / 100;
                          });
                        }
                      },
                      child: const Text('Calculate Interest'),
                    ),
                  ),
                  _gap,
                  Text(
                    'Simple Interest: ${result.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
