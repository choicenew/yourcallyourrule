import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';

/// Animated ambient radar shield orb.
///
/// Tap once to toggle call protection ON/OFF with a smooth color transition.
class ShieldOrb extends StatefulWidget {
  final bool enabled;
  final int score;
  final VoidCallback onTap;

  const ShieldOrb({
    super.key,
    required this.enabled,
    required this.score,
    required this.onTap,
  });

  @override
  State<ShieldOrb> createState() => _ShieldOrbState();
}

class _ShieldOrbState extends State<ShieldOrb>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3600),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAnimation();
  }

  @override
  void didUpdateWidget(covariant ShieldOrb oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.enabled != widget.enabled) {
      _syncAnimation();
    }
  }

  void _syncAnimation() {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (widget.enabled && !reduceMotion) {
      if (!_controller.isAnimating) {
        _controller.repeat();
      }
    } else {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final activeColor = widget.enabled ? tokens.accent : tokens.warning;
    final secondaryColor =
        widget.enabled ? tokens.accentSecondary : tokens.textMuted;

    return Semantics(
      button: true,
      label: widget.enabled
          ? 'Protection active, tap to pause'
          : 'Protection paused, tap to enable',
      child: GestureDetector(
        key: const Key('shield_orb_button'),
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          width: 148,
          height: 148,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                painter: _RadarOrbPainter(
                  progress: widget.enabled ? _controller.value : 0.0,
                  primaryColor: activeColor,
                  secondaryColor: secondaryColor,
                  borderColor: tokens.border,
                  enabled: widget.enabled,
                ),
                child: child,
              );
            },
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOutCubic,
                width: 82,
                height: 82,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      activeColor.withValues(alpha: widget.enabled ? 0.28 : 0.14),
                      tokens.surfaceElevated,
                    ],
                  ),
                  border: Border.all(
                    color: activeColor.withValues(alpha: widget.enabled ? 0.72 : 0.42),
                    width: 1.5,
                  ),
                  boxShadow: [
                    if (widget.enabled)
                      BoxShadow(
                        color: activeColor.withValues(alpha: 0.24),
                        blurRadius: 24,
                        spreadRadius: 2,
                      ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      widget.enabled
                          ? Icons.verified_user_rounded
                          : Icons.gpp_maybe_rounded,
                      color: activeColor,
                      size: 28,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.enabled ? '${widget.score}' : 'OFF',
                      style: CallShieldColors.tabular(
                        TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: tokens.textPrimary,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RadarOrbPainter extends CustomPainter {
  final double progress;
  final Color primaryColor;
  final Color secondaryColor;
  final Color borderColor;
  final bool enabled;

  _RadarOrbPainter({
    required this.progress,
    required this.primaryColor,
    required this.secondaryColor,
    required this.borderColor,
    required this.enabled,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width / 2 - 4;

    // Ambient outer glow
    if (enabled) {
      final glowPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            primaryColor.withValues(alpha: 0.14),
            primaryColor.withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: maxRadius));
      canvas.drawCircle(center, maxRadius, glowPaint);
    }

    // Concentric subtle radar rings
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    for (final factor in [0.72, 0.90]) {
      ringPaint.color = enabled
          ? primaryColor.withValues(alpha: factor == 0.72 ? 0.22 : 0.12)
          : borderColor;
      canvas.drawCircle(center, maxRadius * factor, ringPaint);
    }

    if (!enabled) return;

    // Expanding subtle pulse ring
    final pulseRadius = maxRadius * (0.58 + 0.38 * progress);
    final pulseOpacity = (1.0 - progress) * 0.30;
    final pulsePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = primaryColor.withValues(alpha: pulseOpacity);
    canvas.drawCircle(center, pulseRadius, pulsePaint);

    // Sweeping radar arc
    final startAngle = progress * 2 * math.pi - math.pi / 2;
    const sweepAngle = math.pi * 0.42;
    final arcRect = Rect.fromCircle(center: center, radius: maxRadius * 0.90);
    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: 0,
        endAngle: math.pi * 2,
        colors: [
          primaryColor.withValues(alpha: 0.0),
          secondaryColor.withValues(alpha: 0.55),
          primaryColor.withValues(alpha: 0.90),
        ],
        stops: const [0.0, 0.7, 1.0],
        transform: GradientRotation(startAngle - sweepAngle),
      ).createShader(arcRect);
    canvas.drawArc(arcRect, startAngle - sweepAngle, sweepAngle, false, arcPaint);
  }

  @override
  bool shouldRepaint(covariant _RadarOrbPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.enabled != enabled ||
        oldDelegate.primaryColor != primaryColor;
  }
}
