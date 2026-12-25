import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';

/// Single live telemetry item displayed inside the rolling readout of [ShieldOrb].
@immutable
class ShieldOrbMetric {
  final String value;
  final String label;
  final IconData? icon;

  const ShieldOrbMetric({
    required this.value,
    required this.label,
    this.icon,
  });
}

/// Dual-loop kinetic radar shield orb with a live rolling telemetry readout.
///
/// Tap once to toggle call protection ON/OFF with a smooth color transition.
class ShieldOrb extends StatefulWidget {
  final bool enabled;
  final int score;
  final bool isExpectedCallMode;
  final List<ShieldOrbMetric> metrics;
  final VoidCallback onTap;

  const ShieldOrb({
    super.key,
    required this.enabled,
    required this.score,
    this.isExpectedCallMode = false,
    this.metrics = const [],
    required this.onTap,
  });

  @override
  State<ShieldOrb> createState() => _ShieldOrbState();
}

class _ShieldOrbState extends State<ShieldOrb> with TickerProviderStateMixin {
  late final AnimationController _outerController;
  late final AnimationController _innerController;
  Timer? _tickerTimer;
  int _metricIndex = 0;

  List<ShieldOrbMetric> get _effectiveMetrics {
    if (widget.metrics.isNotEmpty) return widget.metrics;
    return [
      ShieldOrbMetric(
        value: '${widget.score}',
        label: 'SCORE',
      ),
    ];
  }

  @override
  void initState() {
    super.initState();
    _outerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 9000),
    );
    _innerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4500),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAnimations();
  }

  @override
  void didUpdateWidget(covariant ShieldOrb oldWidget) {
    super.didUpdateWidget(oldWidget);
    final metricsLen = _effectiveMetrics.length;
    if (_metricIndex >= metricsLen) {
      _metricIndex = 0;
    }
    if (oldWidget.enabled != widget.enabled ||
        oldWidget.isExpectedCallMode != widget.isExpectedCallMode ||
        oldWidget.metrics.length != widget.metrics.length) {
      _syncAnimations();
    }
  }

  void _syncAnimations() {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final shouldAnimate = widget.enabled && !reduceMotion;

    if (shouldAnimate) {
      if (!_outerController.isAnimating) {
        _outerController.repeat();
      }
      if (!_innerController.isAnimating) {
        _innerController.repeat();
      }
      if (_effectiveMetrics.length > 1) {
        _tickerTimer ??= Timer.periodic(const Duration(seconds: 3), (_) {
          if (!mounted) return;
          setState(() {
            _metricIndex = (_metricIndex + 1) % _effectiveMetrics.length;
          });
        });
      } else {
        _tickerTimer?.cancel();
        _tickerTimer = null;
      }
    } else {
      _outerController.stop();
      _innerController.stop();
      _tickerTimer?.cancel();
      _tickerTimer = null;
    }
  }

  @override
  void dispose() {
    _tickerTimer?.cancel();
    _outerController.dispose();
    _innerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final Color primaryColor;
    final Color secondaryColor;
    if (!widget.enabled) {
      primaryColor = tokens.warning;
      secondaryColor = tokens.textMuted;
    } else if (widget.isExpectedCallMode) {
      primaryColor = tokens.accentSecondary;
      secondaryColor = tokens.accent;
    } else {
      primaryColor = tokens.accent;
      secondaryColor = tokens.accentSecondary;
    }

    final metrics = _effectiveMetrics;
    final currentMetric = metrics[_metricIndex % metrics.length];

    return Semantics(
      button: true,
      label: widget.enabled
          ? (widget.isExpectedCallMode
              ? 'Expecting a call mode active, tap to pause protection'
              : 'Protection active, tap to pause')
          : 'Protection paused, tap to enable',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            key: const Key('shield_orb_button'),
            onTap: widget.onTap,
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: 174,
              height: 174,
              child: AnimatedBuilder(
                animation: Listenable.merge([
                  _outerController,
                  _innerController,
                ]),
                builder: (context, child) {
                  return CustomPaint(
                    painter: _KineticOrbPainter(
                      outerProgress:
                          widget.enabled ? _outerController.value : 0.0,
                      innerProgress:
                          widget.enabled ? _innerController.value : 0.0,
                      primaryColor: primaryColor,
                      secondaryColor: secondaryColor,
                      borderColor: tokens.border,
                      enabled: widget.enabled,
                    ),
                    child: child,
                  );
                },
                child: Center(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutCubic,
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        center: const Alignment(0, -0.25),
                        radius: 0.95,
                        colors: [
                          primaryColor.withValues(
                            alpha: widget.enabled ? 0.26 : 0.12,
                          ),
                          tokens.surfaceElevated,
                        ],
                      ),
                      border: Border.all(
                        color: primaryColor.withValues(
                          alpha: widget.enabled ? 0.72 : 0.40,
                        ),
                        width: 1.5,
                      ),
                      boxShadow: [
                        if (widget.enabled)
                          BoxShadow(
                            color: primaryColor.withValues(alpha: 0.26),
                            blurRadius: 28,
                            spreadRadius: 2,
                          ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            !widget.enabled
                                ? Icons.gpp_maybe_rounded
                                : (widget.isExpectedCallMode
                                    ? Icons.phone_callback_rounded
                                    : Icons.verified_user_rounded),
                            color: primaryColor,
                            size: 24,
                          ),
                          const SizedBox(height: 3),
                          if (!widget.enabled)
                            Text(
                              'PAUSED',
                              key: const Key('shield_orb_readout_paused'),
                              style: CallShieldColors.tabular(
                                TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: tokens.warning,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            )
                          else if (widget.isExpectedCallMode)
                            Text(
                              'EXEMPT',
                              key: const Key('shield_orb_readout_exempt'),
                              style: CallShieldColors.tabular(
                                TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: primaryColor,
                                  letterSpacing: 0.9,
                                ),
                              ),
                            )
                          else
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 320),
                              switchInCurve: Curves.easeOutCubic,
                              switchOutCurve: Curves.easeInCubic,
                              transitionBuilder: (child, animation) {
                                final offset = Tween<Offset>(
                                  begin: const Offset(0, 0.35),
                                  end: Offset.zero,
                                ).animate(animation);
                                return FadeTransition(
                                  opacity: animation,
                                  child: SlideTransition(
                                    position: offset,
                                    child: child,
                                  ),
                                );
                              },
                              child: Column(
                                key: ValueKey(
                                  '${currentMetric.label}-${currentMetric.value}',
                                ),
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    currentMetric.value,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: CallShieldColors.tabular(
                                      TextStyle(
                                        fontSize: 16,
                                        height: 1.05,
                                        fontWeight: FontWeight.w800,
                                        color: tokens.textPrimary,
                                        letterSpacing: -0.3,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 1),
                                  Text(
                                    currentMetric.label,
                                    maxLines: 1,
                                    style: TextStyle(
                                      fontSize: 8.5,
                                      fontWeight: FontWeight.w700,
                                      color: primaryColor,
                                      letterSpacing: 0.9,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (widget.enabled &&
              !widget.isExpectedCallMode &&
              metrics.length > 1) ...[
            const SizedBox(height: 6),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(metrics.length, (index) {
                final active = index == _metricIndex % metrics.length;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 240),
                  margin: const EdgeInsets.symmetric(horizontal: 2.5),
                  width: active ? 12 : 4,
                  height: 4,
                  decoration: BoxDecoration(
                    color: active
                        ? primaryColor
                        : tokens.textMuted.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(999),
                  ),
                );
              }),
            ),
          ],
        ],
      ),
    );
  }
}

class _KineticOrbPainter extends CustomPainter {
  final double outerProgress;
  final double innerProgress;
  final Color primaryColor;
  final Color secondaryColor;
  final Color borderColor;
  final bool enabled;

  _KineticOrbPainter({
    required this.outerProgress,
    required this.innerProgress,
    required this.primaryColor,
    required this.secondaryColor,
    required this.borderColor,
    required this.enabled,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width / 2 - 6;
    final outerRadius = maxRadius * 0.94;
    final innerRadius = maxRadius * 0.74;

    // 1. Ambient outer glow
    if (enabled) {
      final glowPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            primaryColor.withValues(alpha: 0.16),
            primaryColor.withValues(alpha: 0.04),
            primaryColor.withValues(alpha: 0.0),
          ],
          stops: const [0.0, 0.55, 1.0],
        ).createShader(Rect.fromCircle(center: center, radius: maxRadius));
      canvas.drawCircle(center, maxRadius, glowPaint);
    }

    // 2. Subtle structural concentric rings
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..color = enabled ? primaryColor.withValues(alpha: 0.14) : borderColor;
    canvas.drawCircle(center, outerRadius, ringPaint);

    ringPaint.color =
        enabled ? primaryColor.withValues(alpha: 0.20) : borderColor;
    canvas.drawCircle(center, innerRadius, ringPaint);

    if (!enabled) return;

    // 3. Ambient breathing pulse ripple (calm outward expansion)
    final pulseRadius = maxRadius * (0.58 + 0.40 * innerProgress);
    final pulseOpacity = (1.0 - innerProgress) * 0.24;
    final pulsePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = primaryColor.withValues(alpha: pulseOpacity);
    canvas.drawCircle(center, pulseRadius, pulsePaint);

    // 4. INNER LOOP (counter-clockwise, faster): 24 precision dial ticks
    final innerAngle = -innerProgress * 2 * math.pi;
    final tickPaint = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 1.2;
    const tickCount = 24;
    for (var i = 0; i < tickCount; i++) {
      final theta = innerAngle + (i * 2 * math.pi / tickCount);
      final isMajor = i % 6 == 0;
      final tickLen = isMajor ? 5.5 : 3.0;
      tickPaint.color = primaryColor.withValues(alpha: isMajor ? 0.52 : 0.20);
      final p1 = Offset(
        center.dx + math.cos(theta) * (innerRadius - tickLen / 2),
        center.dy + math.sin(theta) * (innerRadius - tickLen / 2),
      );
      final p2 = Offset(
        center.dx + math.cos(theta) * (innerRadius + tickLen / 2),
        center.dy + math.sin(theta) * (innerRadius + tickLen / 2),
      );
      canvas.drawLine(p1, p2, tickPaint);
    }

    // Inner counter-rotating dual gradient arcs
    final innerArcRect = Rect.fromCircle(center: center, radius: innerRadius);
    final innerArcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..color = secondaryColor.withValues(alpha: 0.65);
    canvas.drawArc(
      innerArcRect,
      innerAngle,
      math.pi * 0.26,
      false,
      innerArcPaint,
    );
    innerArcPaint.color = primaryColor.withValues(alpha: 0.72);
    canvas.drawArc(
      innerArcRect,
      innerAngle + math.pi,
      math.pi * 0.22,
      false,
      innerArcPaint,
    );

    // 5. OUTER LOOP (clockwise, slower): segmented radar sweep arc + 3 orbital nodes
    final outerAngle = outerProgress * 2 * math.pi - math.pi / 2;
    final outerArcRect = Rect.fromCircle(center: center, radius: outerRadius);
    const sweepAngle = math.pi * 0.44;
    final outerArcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: 0,
        endAngle: math.pi * 2,
        colors: [
          primaryColor.withValues(alpha: 0.0),
          secondaryColor.withValues(alpha: 0.45),
          primaryColor.withValues(alpha: 0.92),
        ],
        stops: const [0.0, 0.68, 1.0],
        transform: GradientRotation(outerAngle - sweepAngle),
      ).createShader(outerArcRect);
    canvas.drawArc(
      outerArcRect,
      outerAngle - sweepAngle,
      sweepAngle,
      false,
      outerArcPaint,
    );

    // Opposite faint counterbalance arc
    final trailPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..color = secondaryColor.withValues(alpha: 0.28);
    canvas.drawArc(
      outerArcRect,
      outerAngle + math.pi * 0.85,
      math.pi * 0.20,
      false,
      trailPaint,
    );

    // 3 glowing orbital nodes along the outer perimeter
    const nodeOffsets = [0.0, 2.1, 4.2];
    for (var i = 0; i < nodeOffsets.length; i++) {
      final theta = outerAngle + nodeOffsets[i];
      final nodePos = Offset(
        center.dx + math.cos(theta) * outerRadius,
        center.dy + math.sin(theta) * outerRadius,
      );
      final haloPaint = Paint()
        ..color = (i == 0 ? primaryColor : secondaryColor)
            .withValues(alpha: i == 0 ? 0.34 : 0.20);
      canvas.drawCircle(nodePos, i == 0 ? 6.0 : 4.2, haloPaint);

      final corePaint = Paint()
        ..color = i == 0 ? primaryColor : secondaryColor;
      canvas.drawCircle(nodePos, i == 0 ? 2.5 : 1.7, corePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _KineticOrbPainter oldDelegate) {
    return oldDelegate.outerProgress != outerProgress ||
        oldDelegate.innerProgress != innerProgress ||
        oldDelegate.enabled != enabled ||
        oldDelegate.primaryColor != primaryColor ||
        oldDelegate.secondaryColor != secondaryColor;
  }
}
