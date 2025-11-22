import 'package:flutter/material.dart';

class CalculatorButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  const CalculatorButton({
    super.key,
    required this.label,
    required this.onTap,
    this.onLongPress,
  });

  @override
  State<CalculatorButton> createState() => _CalculatorButtonState();
}

class _CalculatorButtonState extends State<CalculatorButton> {
  double _scale = 1.0;

  void _animate() async {
    setState(() => _scale = 0.92);
    await Future.delayed(const Duration(milliseconds: 80));
    setState(() => _scale = 1.0);
  }

  @override
  Widget build(BuildContext context) {
    Color bg = const Color(0xFF4F5D75);
    if (widget.label == "=") bg = Colors.green;
    if (widget.label == "C") bg = Colors.red;
    if (["÷", "×", "-", "+"].contains(widget.label))
      bg = const Color(0xFFEF8354);
    if (widget.label == "π" || widget.label == "e")
      bg = const Color(0xFF2D3142).withOpacity(0.6);

    return AnimatedScale(
      scale: _scale,
      duration: const Duration(milliseconds: 120),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          _animate();
          widget.onTap();
        },
        onLongPress: widget.onLongPress,
        child: Container(
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              widget.label,
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}
