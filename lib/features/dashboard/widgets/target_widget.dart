import 'dart:math';
import 'package:flutter/material.dart';
import 'semi_circle_painter.dart';

class TargetProgress extends StatefulWidget {
  final double value;
  final bool achieved;

  const TargetProgress({
    super.key,
    required this.value,
    required this.achieved,
  });

  @override
  State<TargetProgress> createState() => _TargetProgressState();
}

class _TargetProgressState extends State<TargetProgress>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _progressAnim;
  late Animation<Color?> _colorAnim;
  bool get achieved => widget.achieved;

  @override
  void initState() {
    super.initState();

    final targetPercent = (widget.value / 500).clamp(0.0, 1.0);

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _progressAnim = Tween<double>(
      begin: 0,
      end: targetPercent,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _colorAnim = ColorTween(
      begin: const Color.fromARGB(255, 71, 1, 1),
      end: _getStatusColor(targetPercent, widget.achieved),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // 🎨 COLOR LOGIC
  Color _getStatusColor(double value, bool achieved) {
    if (achieved) return Colors.green;
    if (value > 0.75) return Colors.yellow;
    if (value > 0.50) return Colors.orange;
    if (value > 0.25) return Colors.redAccent;
    return Colors.red;
  }

  // 📝 TEXT LOGIC
  String _getStatusText(double value, bool achieved) {
    if (achieved) return '🎉 Target achieved';
    if (value > 0.75) return 'Almost there';
    if (value > 0.50) return 'Good progress';
    if (value > 0.25) return 'Start shopping';
    return 'No activity yet';
  }

  // 🔥 ICON LOGIC
  IconData _getStatusIcon(double value, bool achieved) {
    if (achieved) return Icons.celebration_rounded;
    if (value > 0.75) return Icons.trending_up_rounded;
    if (value > 0.50) return Icons.show_chart_rounded;
    if (value > 0.25) return Icons.shopping_cart_rounded;
    return Icons.shopping_cart_outlined;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Theme.of(context).cardColor,
      ),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final value = _progressAnim.value;
          final color = _colorAnim.value ?? Colors.orange;

          return Column(
            children: [
              SizedBox(
                height: 150, // ⬅ reduced from 200
                width: double.infinity,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    /// 🔵 Semi Circle
                    CustomPaint(
                      size: const Size(double.infinity, 140),
                      painter: SemiCirclePainter(percent: value, color: color),
                    ),

                    /// 🧍 USER GIF (CENTER)
                    Positioned(
                      bottom: 10, // ⬅ move up
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 600),
                        opacity: _controller.value,
                        child: Container(
                          height: 90, // ⬅ reduced from 130
                          width: 90,
                          child: Image.network(
                            'https://miro.medium.com/1*ZaxfgqCN8pAW21nYk753aA.gif',
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) =>
                                Icon(Icons.person, size: 36, color: color),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              /// 🎯 MAIN STATUS
              // Text(
              //   achieved ? '🎉 Target achieved' : '🛒 Shop to achieve target',
              //   style: TextStyle(
              //     color: color,
              //     fontWeight: FontWeight.w600,
              //     fontSize: 14, // ⬅ slightly smaller
              //   ),
              // ),

              // const SizedBox(height: 4),

              /// ✨ DETAIL STATUS (ANIMATED)
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 450),
                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.2),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: Row(
                  key: ValueKey(_getStatusText(value, widget.achieved)),
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _getStatusIcon(value, widget.achieved),
                      color: color,
                      size: 18, // ⬅ smaller icon
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _getStatusText(value, widget.achieved),
                      style: TextStyle(
                        color: color,
                        fontSize: 13, // ⬅ compact
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Text(
                '🎉 To avail all the benefits minimum 500 coins spend necessary.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 10, // ⬅ slightly smaller
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Container(
  //     padding: const EdgeInsets.all(20),
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(20),
  //       color: Theme.of(context).cardColor,
  //     ),
  //     child: AnimatedBuilder(
  //       animation: _controller,
  //       builder: (context, _) {
  //         final value = _progressAnim.value;
  //         final color = _colorAnim.value ?? Colors.orange;

  //         return Column(
  //           children: [
  //             SizedBox(
  //               height: 200,
  //               width: double.infinity,
  //               child: CustomPaint(
  //                 painter: SemiCirclePainter(percent: value, color: color),
  //               ),
  //             ),

  //             const SizedBox(height: 12),

  //             // ✨ STATUS (Animated)
  //             AnimatedSwitcher(
  //               duration: const Duration(milliseconds: 500),
  //               transitionBuilder: (child, animation) {
  //                 return ScaleTransition(
  //                   scale: CurvedAnimation(
  //                     parent: animation,
  //                     curve: Curves.easeOutBack,
  //                   ),
  //                   child: FadeTransition(opacity: animation, child: child),
  //                 );
  //               },
  //               child: Row(
  //                 key: ValueKey(_getStatusText(value, widget.achieved)),
  //                 mainAxisAlignment: MainAxisAlignment.center,
  //                 children: [
  //                   Icon(
  //                     _getStatusIcon(value, widget.achieved),
  //                     color: color,
  //                     size: 22,
  //                   ),
  //                   const SizedBox(width: 8),
  //                   Text(
  //                     _getStatusText(value, widget.achieved),
  //                     style: TextStyle(
  //                       color: color,
  //                       fontSize: 15,
  //                       fontWeight: FontWeight.w600,
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ],
  //         );
  //       },
  //     ),
  //   );
  // }
}
