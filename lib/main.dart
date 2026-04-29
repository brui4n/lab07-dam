import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora Premium',
      theme: ThemeData(
        brightness: Brightness.dark,
        fontFamily: 'Roboto', // Fuente estándar que luce bien
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Usamos un Container como fondo para poder ponerle un gradiente
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF13131E), // Azul nocturno muy oscuro
              Color(0xFF282845), // Azul purpura oscuro
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Pantalla de la calculadora
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                  alignment: Alignment.bottomRight,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.bottomRight,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '1,234 × 2',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.5), // Transparencia elegante
                            fontSize: 32,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          '2,468',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 90,
                            fontWeight: FontWeight.w200,
                            letterSpacing: -2, // Acercar números para un look moderno
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Teclado con estilo "Glassmorphism"
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        _buildButton('AC', type: _ButtonType.secondary),
                        const SizedBox(width: 16),
                        _buildButton('+/-', type: _ButtonType.secondary),
                        const SizedBox(width: 16),
                        _buildButton('%', type: _ButtonType.secondary),
                        const SizedBox(width: 16),
                        _buildButton('÷', type: _ButtonType.accent),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _buildButton('7'),
                        const SizedBox(width: 16),
                        _buildButton('8'),
                        const SizedBox(width: 16),
                        _buildButton('9'),
                        const SizedBox(width: 16),
                        _buildButton('×', type: _ButtonType.accent),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _buildButton('4'),
                        const SizedBox(width: 16),
                        _buildButton('5'),
                        const SizedBox(width: 16),
                        _buildButton('6'),
                        const SizedBox(width: 16),
                        _buildButton('-', type: _ButtonType.accent),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _buildButton('1'),
                        const SizedBox(width: 16),
                        _buildButton('2'),
                        const SizedBox(width: 16),
                        _buildButton('3'),
                        const SizedBox(width: 16),
                        _buildButton('+', type: _ButtonType.accent),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _buildButton('0', isWide: true),
                        const SizedBox(width: 16),
                        _buildButton('.'),
                        const SizedBox(width: 16),
                        _buildButton('=', type: _ButtonType.equal),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButton(
    String text, {
    bool isWide = false,
    _ButtonType type = _ButtonType.primary,
  }) {

    // Definir estilos según el tipo de botón
    Color textColor = Colors.white;
    BoxDecoration decoration;

    if (type == _ButtonType.accent || type == _ButtonType.equal) {

      // Botones de operaciones: Gradiente de colores vibrantes
      decoration = BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF512F), Color(0xFFDD2476)], // Gradiente atardecer
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFDD2476).withOpacity(0.4), // Sombra con color
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      );
    } else if (type == _ButtonType.secondary) {

      // Botones especiales (AC, +/-, %): Efecto cristal claro
      decoration = BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
      );
    } else {

      // Botones numéricos normales: Efecto cristal oscuro
      decoration = BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.08), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      );
    }
  
    return Expanded(
      flex: isWide ? 2 : 1,
      child: Container(
        height: 75, // Ligeramente más pequeños para un diseño más estilizado
        decoration: decoration,
        child: Align(
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 32,
              fontWeight: type == _ButtonType.equal || type == _ButtonType.accent 
                  ? FontWeight.w600 
                  : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}

// Enumeración para manejar los tipos de botones fácilmente
enum _ButtonType { primary, secondary, accent, equal }
