import 'package:flutter/material.dart';

class ModernThemeSwitch extends StatefulWidget {
  final Function(bool)? onToggle; // optional callback

  const ModernThemeSwitch({super.key, this.onToggle});

  @override
  State<ModernThemeSwitch> createState() => _ModernThemeSwitchState();
}

class _ModernThemeSwitchState extends State<ModernThemeSwitch>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool isDark = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
      value: isDark ? 1.0 : 0.0,
    );
  }

  void _toggle() {
    setState(() => isDark = !isDark);
    isDark ? _controller.forward() : _controller.reverse();

    // optional callback if parent cares
    widget.onToggle?.call(isDark);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Container(
            width: 70,
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Color.lerp(
                Colors.grey.shade400,
                Colors.indigo,
                _controller.value,
              ),
            ),
            child: Stack(
              children: [
                // Sun icon (left)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Icon(
                    Icons.wb_sunny,
                    color: Colors.white.withOpacity(0.9),
                    size: 18,
                  ),
                ),
                // Moon icon (right)
                Align(
                  alignment: Alignment.centerRight,
                  child: Icon(
                    Icons.nightlight_round,
                    color: Colors.white.withOpacity(0.9),
                    size: 18,
                  ),
                ),
                // Toggle knob
                Align(
                  alignment: Alignment.lerp(
                    Alignment.centerLeft,
                    Alignment.centerRight,
                    _controller.value,
                  )!,
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
