// lib/views/calculator_view.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../vistaModelos/calculadora_vistamodelo.dart';

//  un ConsumerWidget
class CalculatorView extends ConsumerWidget {

  //  controladores
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();

  CalculatorView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // escuchando el estado
    final state = ref.watch(calculatorProvider);

    // leyendoel ViewModel
    final viewModel = ref.read(calculatorProvider.notifier);

    //  La UI (Scaffold)
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora MVVC'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      // Usamos un color de fondo diferente
      backgroundColor: Colors.grey[50],
      // Usamos SingleChildScrollView para evitar que el teclado tape la UI
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              // --- SECCIÓN DE RESULTADO (Display) ---
              // Un "display" más visual para el resultado
              Container(
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'Resultado',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                    // Formateamos el resultado a 2 decimales
                    Text(
                      state.result.toStringAsFixed(2),
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // --- SECCIÓN DE ENTRADAS (Inputs) ---
              // Damos estilo a los campos de texto
              TextField(
                controller: _controller1,
                decoration: InputDecoration(
                  labelText: 'Número 1',
                  prefixIcon: const Icon(Icons.looks_one_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 16),

              TextField(
                controller: _controller2,
                decoration: InputDecoration(
                  labelText: 'Número 2',
                  prefixIcon: const Icon(Icons.looks_two_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 24),

              // --- SECCIÓN DE BOTONES (Operaciones) ---
              // Usamos un GridView para los botones, se ve muy diferente
              GridView.count(
                crossAxisCount: 2, // 2 botones por fila
                shrinkWrap: true, // Necesario dentro de un Column
                physics: const NeverScrollableScrollPhysics(), // Evita scroll interno
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.5, // Ajusta la relación alto/ancho del botón
                children: [

                  // Usamos un helper para crear botones con íconos
                  _buildOperationButton(
                    context: context,
                    icon: Icons.add,
                    label: 'Sumar',
                    color: Colors.blue,
                    onPressed: () {
                      viewModel.add(_controller1.text, _controller2.text);
                    },
                  ),

                  _buildOperationButton(
                    context: context,
                    icon: Icons.remove,
                    label: 'Restar',
                    color: Colors.orange,
                    onPressed: () {
                      viewModel.subtract(_controller1.text, _controller2.text);
                    },
                  ),

                  _buildOperationButton(
                    context: context,
                    icon: Icons.close, // Ícono de 'multiplicar'
                    label: 'Multiplicar',
                    color: Colors.green,
                    onPressed: () {
                      viewModel.multiply(_controller1.text, _controller2.text);
                    },
                  ),

                  _buildOperationButton(
                    context: context,
                    icon: Icons.percent_outlined, // Un ícono para 'dividir'
                    label: 'Dividir',
                    color: Colors.red,
                    onPressed: () {
                      viewModel.divide(_controller1.text, _controller2.text);
                    },
                  ),

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGET HELPER ---
  // He movido la lógica del botón a una función separada
  // Esto hace el código 'build' principal más limpio
  Widget _buildOperationButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white, // Color del texto e ícono
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      onPressed: onPressed,
    );
  }
}