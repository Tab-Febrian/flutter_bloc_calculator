import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/calculator_bloc.dart';
import '../event/calculator_event.dart';
import '../state/calculator_state.dart';

class CalculatorPage extends StatelessWidget {
  final TextEditingController aController = TextEditingController();
  final TextEditingController bController = TextEditingController();

  CalculatorPage({super.key});

  double _getA() => double.tryParse(aController.text) ?? 0;
  double _getB() => double.tryParse(bController.text) ?? 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculator BLoc")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: aController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Input Num. 1",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: bController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Input Num. 2",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _btn(context, "+", () {
                  context.read<CalculatorBloc>()
                      .add(AddEvent(_getA(), _getB()));
                }),
                _btn(context, "-", () {
                  context.read<CalculatorBloc>()
                      .add(SubEvent(_getA(), _getB()));
                }),
                _btn(context, "×", () {
                  context.read<CalculatorBloc>()
                      .add(MulEvent(_getA(), _getB()));
                }),
                _btn(context, "÷", () {
                  context.read<CalculatorBloc>()
                      .add(DivEvent(_getA(), _getB()));
                }),
              ],
            ),

            const SizedBox(height: 24),

            BlocBuilder<CalculatorBloc, CalculatorState>(
              builder: (context, state) {
                if (state is CalculatorResult) {
                  return Text(
                    "Result : ${state.result}",
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  );
                }
                return const Text(
                  "Result : 0",
                  style: TextStyle(fontSize: 22),
                );
              },
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  aController.clear();
                  bController.clear();
                  context.read<CalculatorBloc>().add(ResetEvent());
                },
                child: Text("RESET"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _btn(BuildContext context, String text, VoidCallback onTap) {
    return ElevatedButton(
      onPressed: onTap,
      child: Text(text, style: const TextStyle(fontSize: 20)),
    );
  }
}
