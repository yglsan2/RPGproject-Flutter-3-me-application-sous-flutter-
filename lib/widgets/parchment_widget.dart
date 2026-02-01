import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Encadré style ancien manuscrit / parchemin de taverne (taches, bordure cuir, texture).
class ParchmentWidget extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final double? borderRadius;

  const ParchmentWidget({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? 16;
    return Container(
      padding: padding ?? const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFFF2E9D8),
            AppTheme.medievalCream,
            const Color(0xFFE8DCC0),
            const Color(0xFFE2D4B8),
            AppTheme.medievalCream.withValues(alpha: 0.95),
          ],
          stops: const [0.0, 0.2, 0.5, 0.75, 1.0],
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius),
          topRight: Radius.circular(radius * 0.9),
          bottomLeft: Radius.circular(radius * 0.85),
          bottomRight: Radius.circular(radius),
        ),
        border: Border.all(
          color: AppTheme.medievalBronze.withValues(alpha: 0.6),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.medievalDarkBrown.withValues(alpha: 0.35),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: AppTheme.medievalBrown.withValues(alpha: 0.15),
            blurRadius: 2,
            offset: const Offset(0, 1),
            spreadRadius: -1,
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          _buildStain(40, 20, 0.12, 25),
          _buildStain(12, 80, 0.08, 18),
          _buildStain(120, 8, 0.1, 22),
          _buildStain(200, 100, 0.07, 30),
          _buildStain(16, 140, 0.09, 20),
          _buildStain(280, 60, 0.06, 24),
          Padding(
            padding: const EdgeInsets.only(top: 0),
            child: child,
          ),
        ],
      ),
    );
  }

  static Widget _buildStain(double left, double top, double alpha, double size) {
    return Positioned(
      left: left,
      top: top,
      child: IgnorePointer(
        child: Container(
          width: size,
          height: size * 0.8,
          decoration: BoxDecoration(
            color: AppTheme.medievalBrown.withValues(alpha: alpha),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
