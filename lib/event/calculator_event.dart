abstract class CalculatorEvent {}

class AddEvent extends CalculatorEvent {
  final double a, b;
  AddEvent(this.a, this.b);
}

class SubEvent extends CalculatorEvent {
  final double a, b;
  SubEvent(this.a, this.b);
}

class MulEvent extends CalculatorEvent {
  final double a, b;
  MulEvent(this.a, this.b);
}

class DivEvent extends CalculatorEvent {
  final double a, b;
  DivEvent(this.a, this.b);
}

class ResetEvent extends CalculatorEvent {}