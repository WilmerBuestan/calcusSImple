
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../modelos/calculadora_estado.dart';

// El VistaModelo: Hereda de StateNotifier (de Riverpod)
// Manejará un estado de tipo <CalculatorState>
class CalculatorViewModel extends StateNotifier<CalculatorState> {

  //  El constructor: Define el estado inicial
  CalculatorViewModel() : super(CalculatorState(result: 0.0));

  //Lógica de negocio (las funciones que la Vista llamará)
  void add(String num1, String num2) {
    final n1 = double.tryParse(num1) ?? 0.0;
    final n2 = double.tryParse(num2) ?? 0.0;
    // Actualiza el estado
    // (Creamos una NUEVA copia del estado, no modificamos la anterior)
    state = state.copyWith(result: n1 + n2);
  }

  void subtract(String num1, String num2) {
    final n1 = double.tryParse(num1) ?? 0.0;
    final n2 = double.tryParse(num2) ?? 0.0;
    state = state.copyWith(result: n1 - n2);
  }

  void multiply(String num1, String num2) {
    final n1 = double.tryParse(num1) ?? 0.0;
    final n2 = double.tryParse(num2) ?? 0.0;
    state = state.copyWith(result: n1 * n2);
  }

  void divide(String num1, String num2) {
    final n1 = double.tryParse(num1) ?? 0.0;
    final n2 = double.tryParse(num2) ?? 1.0; // Evitar división por cero
    state = state.copyWith(result: n1 / n2);
  }
}

//  El "Provider" (de Riverpod)
// Esto es lo que usará la Vista para "encontrar" el VistaModelo.
// Es una variable global (constante)
final calculatorProvider = StateNotifierProvider<CalculatorViewModel, CalculatorState>((ref) {
  return CalculatorViewModel();
});