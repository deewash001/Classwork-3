import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  String? result;

  final _gap = const SizedBox(height: 8);
  final _globalKey = GlobalKey<FormState>();

  void calculate(String operator) {
    if (!_globalKey.currentState!.validate()) return;

    final first = double.tryParse(firstController.text.trim());
    final second = double.tryParse(secondController.text.trim());

    if (first == null || second == null) {
      setState(() {
        result = 'Please enter valid numbers';
      });
      return;
    }

    setState(() {
      switch (operator) {
        case '+':
          result = 'Result: ${(first + second).toStringAsFixed(2)}';
          break;
        case '-':
          result = 'Result: ${(first - second).toStringAsFixed(2)}';
          break;
        case '*':
          result = 'Result: ${(first * second).toStringAsFixed(2)}';
          break;
        case '/':
          result = second == 0
              ? 'Cannot divide by Zero'
              : 'Result: ${(first / second).toStringAsFixed(2)}';
          break;
      }
    });
  }

  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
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
            padding: const EdgeInsets.all(10),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  MyTextFormFieldWidget(
                    controller: firstController,
                    labelText: 'Enter first no.',
                    errorText: 'Please enter first no.',
                  ),
                  _gap,
                  MyTextFormFieldWidget(
                    controller: secondController,
                    labelText: 'Enter second no.',
                    errorText: 'Please enter second no.',
                  ),
                  _gap,
                  MyButtonWidget(text: 'Add', onPressed: () => calculate('+')),
                  _gap,
                  MyButtonWidget(
                    text: 'Subtract',
                    onPressed: () => calculate('-'),
                  ),
                  _gap,
                  MyButtonWidget(
                    text: 'Multiply',
                    onPressed: () => calculate('*'),
                  ),
                  _gap,
                  MyButtonWidget(
                    text: 'Division',
                    onPressed: () => calculate('/'),
                  ),
                  _gap,
                  Text(
                    result ?? 'Result will appear here',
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

class MyButtonWidget extends StatelessWidget {
  const MyButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          elevation: 3,
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: onPressed,
        child: Text(text),
      ),
    );
  }
}

class MyTextFormFieldWidget extends StatelessWidget {
  const MyTextFormFieldWidget({
    super.key,
    required this.controller,
    required this.labelText,
    required this.errorText,
    this.isObscure = false,
  });

  final TextEditingController controller;
  final String labelText;
  final String errorText;
  final bool isObscure;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isObscure,
      keyboardType: isObscure
          ? TextInputType.text
          : const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        border: const OutlineInputBorder(),
        labelText: labelText,
        prefixIcon: Icon(isObscure ? Icons.lock : Icons.numbers),
        suffixIcon: IconButton(
          onPressed: controller.clear,
          icon: const Icon(Icons.clear),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.indigo),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.indigo, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.black),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.black),
        ),
      ),
      cursorColor: Colors.red,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return errorText;
        }
        if (double.tryParse(value.trim()) == null) {
          return 'Please enter a valid number';
        }
        return null;
      },
    );
  }
}
