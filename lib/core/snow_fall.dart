import 'dart:math';

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

class SnowFall extends StatefulWidget {
  const SnowFall({
    super.key,
    required this.numberOfFlakes,
    required this.child,
  });

  final int numberOfFlakes;
  final Widget child;

  @override
  State<SnowFall> createState() => _SnowFallState();
}

class _SnowFallState extends State<SnowFall>
    with SingleTickerProviderStateMixin {
  final Map<String, SnowSurface> _surfaces = {};

  void registerSurface(
    String id,
    BuildContext context, {
    required double maxSnowDepth,
  }) {
    unregisterSurface(id);

    _surfaces[id] = SnowSurface(
      id: id,
      context: context,
      maxSnowDepth: maxSnowDepth,
    );
  }

  void unregisterSurface(String id) {
    final surface = _surfaces.remove(id);

    if (surface == null) return;

    for (final flake in surface.accumulatedSnow) {
      flake.isLanded = false;
      flake.landedPosition = null;
      flake.y = -0.05;
      flake.time = 0;
    }

    surface.accumulatedSnow.clear();
  }

  @override
  Widget build(BuildContext context) {
    return FallingSnow(
      numberOfFlakes: widget.numberOfFlakes,
      vsync: this,
      surfaces: _surfaces,
      child: widget.child,
    );
  }
}

class FallingSnow extends SingleChildRenderObjectWidget {
  const FallingSnow({
    super.key,
    this.numberOfFlakes = 50,
    this.minSize = 1.0,
    this.maxSize = 6.0,
    this.minSpeed = 1.0,
    this.maxSpeed = 3.0,
    required this.vsync,
    required this.surfaces,
    required Widget child,
  }) : super(child: child);

  final int numberOfFlakes;
  final double minSize;
  final double maxSize;
  final double minSpeed;
  final double maxSpeed;

  final TickerProvider vsync;
  final Map<String, SnowSurface> surfaces;

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderFallingSnow(
      numberOfFlakes: numberOfFlakes,
      minSize: minSize,
      maxSize: maxSize,
      minSpeed: minSpeed,
      maxSpeed: maxSpeed,
      surfaces: surfaces,
      vsync: vsync,
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    RenderFallingSnow renderObject,
  ) {
    renderObject
      ..numberOfFlakes = numberOfFlakes
      ..minSize = minSize
      ..maxSize = maxSize
      ..minSpeed = minSpeed
      ..maxSpeed = maxSpeed
      ..surfaces = surfaces;
  }
}

class SnowCatcher extends StatefulWidget {
  const SnowCatcher({
    super.key,
    required this.id,
    required this.child,
    this.maxSnowDepth = 20.0,
  });

  final String id;
  final Widget child;
  final double maxSnowDepth;

  @override
  State<SnowCatcher> createState() => _SnowCatcherState();
}

class _SnowCatcherState extends State<SnowCatcher> {
  _SnowFallState? _snowFallState;

  void _registerWithSnowRenderer() {
    final ancestor = context.findAncestorStateOfType<_SnowFallState>();

    _snowFallState = ancestor;

    ancestor?.registerSurface(
      widget.id,
      context,
      maxSnowDepth: widget.maxSnowDepth,
    );
  }

  void _unregisterWithSnowRenderer(String id) {
    _snowFallState?.unregisterSurface(id);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _unregisterWithSnowRenderer(widget.id);
    _registerWithSnowRenderer();
  }

  @override
  void didUpdateWidget(covariant SnowCatcher oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.id != widget.id ||
        oldWidget.maxSnowDepth != widget.maxSnowDepth) {
      _unregisterWithSnowRenderer(oldWidget.id);
      _registerWithSnowRenderer();
    }
  }

  @override
  void dispose() {
    _unregisterWithSnowRenderer(widget.id);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}

class Snowflake {
  Snowflake({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.swingOffset,
    required this.swingAmount,
    required this.swingSpeed,
  });

  double x;
  double y;

  final double size;
  final double speed;
  final double swingOffset;
  final double swingAmount;
  final double swingSpeed;

  double time = 0.0;

  bool isLanded = false;

  Offset? landedPosition;
}

class SnowSurface {
  SnowSurface({
    required this.id,
    required this.context,
    this.maxSnowDepth = 20.0,
  });

  final String id;
  final BuildContext context;
  final double maxSnowDepth;

  final List<Snowflake> accumulatedSnow = [];

  bool get isFull => accumulatedSnow.length >= maxSnowDepth;
}

class RenderFallingSnow extends RenderProxyBox {
  RenderFallingSnow({
    required int numberOfFlakes,
    required double minSize,
    required double maxSize,
    required double minSpeed,
    required double maxSpeed,
    required Map<String, SnowSurface> surfaces,
    required TickerProvider vsync,
  }) : _numberOfFlakes = numberOfFlakes,
       _minSize = minSize,
       _maxSize = maxSize,
       _minSpeed = minSpeed,
       _maxSpeed = maxSpeed,
       _surfaces = surfaces {
    _initializeSnowflakes();

    _controller = AnimationController(
      vsync: vsync,
      duration: const Duration(days: 1),
    );

    _controller.addListener(markNeedsPaint);
  }

  late final AnimationController _controller;

  late List<Snowflake> _snowflakes;

  final Random _random = Random();

  int _numberOfFlakes;

  double _minSize;
  double _maxSize;
  double _minSpeed;
  double _maxSpeed;

  Map<String, SnowSurface> _surfaces;

  int get numberOfFlakes => _numberOfFlakes;

  set numberOfFlakes(int value) {
    if (_numberOfFlakes == value) return;

    _numberOfFlakes = value;

    _initializeSnowflakes();
    _updateAnimation();

    markNeedsPaint();
  }

  double get minSize => _minSize;

  set minSize(double value) {
    if (_minSize == value) return;

    _minSize = value;
    _initializeSnowflakes();

    markNeedsPaint();
  }

  double get maxSize => _maxSize;

  set maxSize(double value) {
    if (_maxSize == value) return;

    _maxSize = value;
    _initializeSnowflakes();

    markNeedsPaint();
  }

  double get minSpeed => _minSpeed;

  set minSpeed(double value) {
    if (_minSpeed == value) return;

    _minSpeed = value;
    _initializeSnowflakes();

    markNeedsPaint();
  }

  double get maxSpeed => _maxSpeed;

  set maxSpeed(double value) {
    if (_maxSpeed == value) return;

    _maxSpeed = value;
    _initializeSnowflakes();

    markNeedsPaint();
  }

  Map<String, SnowSurface> get surfaces => _surfaces;

  set surfaces(Map<String, SnowSurface> value) {
    if (identical(_surfaces, value)) return;

    _surfaces = value;
    _initializeSnowflakes();

    markNeedsPaint();
  }

  void _updateAnimation() {
    if (attached && _numberOfFlakes > 0) {
      if (!_controller.isAnimating) {
        _controller.repeat();
      }
    } else {
      _controller.stop();
    }
  }

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _updateAnimation();
  }

  @override
  void detach() {
    _controller.stop();
    super.detach();
  }

  void _initializeSnowflakes() {
    for (final surface in _surfaces.values) {
      surface.accumulatedSnow.clear();
    }

    _snowflakes = List.generate(_numberOfFlakes, (_) => _createSnowflake());
  }

  Snowflake _createSnowflake({double? y}) {
    return Snowflake(
      x: _random.nextDouble(),
      y: y ?? _random.nextDouble(),
      size: _minSize + _random.nextDouble() * (_maxSize - _minSize),
      speed: _minSpeed + _random.nextDouble() * (_maxSpeed - _minSpeed),
      swingOffset: _random.nextDouble() * 2 * pi,
      swingAmount: _random.nextDouble() * 0.05 + 0.02,
      swingSpeed: _random.nextDouble() * 2.0 + 1.0,
    );
  }

  void _releaseSurfaceSnow(SnowSurface surface) {
    for (final flake in surface.accumulatedSnow) {
      final position = flake.landedPosition;

      if (position != null && size.width > 0 && size.height > 0) {
        flake.x = position.dx / size.width;
        flake.y = position.dy / size.height;
      }

      flake.isLanded = false;
      flake.landedPosition = null;
      flake.time = 0.0;
    }

    surface.accumulatedSnow.clear();
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (child != null) {
      context.paintChild(child!, offset);
    }

    if (_numberOfFlakes == 0 || size.isEmpty) return;

    final canvas = context.canvas;

    canvas.save();
    canvas.translate(offset.dx, offset.dy);
    canvas.clipRect(Offset.zero & size);

    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    for (final flake in _snowflakes) {
      if (flake.isLanded && flake.landedPosition != null) {
        paint.color = Colors.white.withValues(
          alpha: (flake.size / _maxSize).clamp(0.0, 1.0).toDouble(),
        );

        canvas.drawCircle(flake.landedPosition!, flake.size, paint);

        continue;
      }

      flake.time += flake.swingSpeed * 0.02;

      flake.y += flake.speed * 0.001;

      flake.x += sin(flake.time + flake.swingOffset) * flake.swingAmount * 0.02;

      final x = flake.x * size.width;
      final y = flake.y * size.height;

      final flakePos = Offset(x, y);

      bool landed = false;

      for (final surface in _surfaces.values) {
        if (surface.isFull) continue;

        bool landedOnSnow = false;

        for (final landedFlake in surface.accumulatedSnow) {
          if (landedFlake.landedPosition == null) {
            continue;
          }

          if (_checkSnowflakeCollision(
            flakePos,
            flake.size,
            landedFlake.landedPosition!,
            landedFlake.size,
          )) {
            landedOnSnow = true;
            break;
          }
        }

        if (landedOnSnow || _checkCollision(flakePos, flake.size, surface)) {
          flake.isLanded = true;
          flake.landedPosition = flakePos;

          surface.accumulatedSnow.add(flake);

          landed = true;

          if (surface.isFull) {
            _releaseSurfaceSnow(surface);
          }

          break;
        }
      }

      if (!landed) {
        if (flake.y > 1.0) {
          flake.y = -0.05;
          flake.x = _random.nextDouble();
          flake.time = 0.0;
        }

        if (flake.x < 0.0) {
          flake.x = 1.0;
        } else if (flake.x > 1.0) {
          flake.x = 0.0;
        }
      }

      paint.color = Colors.white.withValues(
        alpha: (flake.size / _maxSize).clamp(0.0, 1.0).toDouble(),
      );

      canvas.drawCircle(flakePos, flake.size, paint);
    }

    canvas.restore();
  }

  bool _checkSnowflakeCollision(
    Offset fallingFlakePos,
    double fallingFlakeSize,
    Offset landedFlakePos,
    double landedFlakeSize,
  ) {
    final fallingBottom = fallingFlakePos.dy + fallingFlakeSize;

    final landedTop = landedFlakePos.dy - landedFlakeSize;

    final horizontalDistance = (fallingFlakePos.dx - landedFlakePos.dx).abs();

    final combinedRadius = fallingFlakeSize + landedFlakeSize;

    if (horizontalDistance <= combinedRadius) {
      if (fallingBottom >= landedTop && fallingBottom <= landedTop + 5) {
        return true;
      }
    }

    return false;
  }

  bool _checkCollision(Offset flakePos, double flakeSize, SnowSurface surface) {
    if (!surface.context.mounted) return false;

    final renderObject = surface.context.findRenderObject();

    if (renderObject is! RenderBox ||
        !renderObject.attached ||
        !renderObject.hasSize) {
      return false;
    }

    final position = renderObject.localToGlobal(Offset.zero, ancestor: this);

    final rect = position & renderObject.size;

    final flakeBottom = flakePos.dy + flakeSize;
    final surfaceTop = rect.top;

    if (flakePos.dx >= rect.left && flakePos.dx <= rect.right) {
      if (flakeBottom >= surfaceTop && flakeBottom <= surfaceTop + 5) {
        return true;
      }
    }

    return false;
  }

  @override
  void dispose() {
    _controller.removeListener(markNeedsPaint);
    _controller.dispose();

    super.dispose();
  }
}
