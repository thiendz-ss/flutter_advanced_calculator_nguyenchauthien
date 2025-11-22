// lib/widgets/display_area.dart
import 'package:flutter/material.dart';

class DisplayArea extends StatelessWidget {
  final String expression;
  final String result;
  final double fontScale;

  const DisplayArea({
    super.key,
    required this.expression,
    required this.result,
    this.fontScale = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF121212).withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: Text(
              expression,
              style: TextStyle(color: Colors.white70, fontSize: 16 * fontScale),
            ),
          ),
          const SizedBox(height: 8),
          AnimatedOpacity(
            duration: const Duration(milliseconds: 250),
            opacity: result.isEmpty ? 0.9 : 1.0,
            child: Text(
              result,
              style: TextStyle(
                color: Colors.white,
                fontSize: 36 * fontScale,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
