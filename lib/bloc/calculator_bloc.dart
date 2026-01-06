import 'package:flutter_bloc/flutter_bloc.dart';
import '../event/calculator_event.dart';
import '../state/calculator_state.dart';

class CalculatorBloc extends Bloc<CalculatorEvent, CalculatorState> {
  CalculatorBloc() : super(CalculatorInitial()) {
    on<AddEvent>((event, emit) {
      emit(CalculatorResult(event.a + event.b));
    });

    on<SubEvent>((event, emit) {
      emit(CalculatorResult(event.a - event.b));
    });

    on<MulEvent>((event, emit) {
      emit(CalculatorResult(event.a * event.b));
    });

    on<DivEvent>((event, emit) {
      emit(CalculatorResult(event.b == 0 ? 0 : event.a / event.b));
    });

    on<ResetEvent>((event, emit) {
      emit(CalculatorInitial());
    });
  }
}
