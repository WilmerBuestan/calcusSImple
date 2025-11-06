
// Esta clase representa el ESTADO de nuestra calculadora
class CalculatorState {
  final double result;

  // Constructor
  CalculatorState({this.result = 0.0});

  // Método para crear una copia del estado con un nuevo resultado
  CalculatorState copyWith({double? result}) {
    return CalculatorState(
      result: result ?? this.result,
    );
  }
}