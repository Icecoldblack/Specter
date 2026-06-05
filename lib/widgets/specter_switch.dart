import 'package:flutter/material.dart';

import '../theme/tokens.dart';

/// A small pill toggle matching the prototype's hand-rolled switches.
class SpecterSwitch extends StatelessWidget {
  const SpecterSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.width = 52,
    this.height = 31,
    this.activeColor = SpecterColors.forest,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final double width;
  final double height;
  final Color activeColor;

  @override
  Widget build(BuildContext context) {
    final knob = height - 6;
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: value ? activeColor : SpecterColors.eggshell2,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              top: 3,
              left: value ? width - knob - 3 : 3,
              child: Container(
                width: knob,
                height: knob,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x40000000),
                      blurRadius: 3,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
