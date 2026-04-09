import 'package:flutter/material.dart';
import 'package:kuaitao/app/theme/app_theme.dart';

class RunnaoMascot extends StatefulWidget {
  final double size;
  final bool isAnimated;

  const RunnaoMascot({
    super.key,
    this.size = 96.0,
    this.isAnimated = true,
  });

  @override
  State<RunnaoMascot> createState() => _RunnaoMascotState();
}

class _RunnaoMascotState extends State<RunnaoMascot>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _bobAnimation;
  late Animation<double> _rotateAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    _bobAnimation = TweenSequence<double>([
      TweenSequenceItem(
          tween: Tween(begin: 0.0, end: -4.0)
              .chain(CurveTween(curve: Curves.easeInOut)),
          weight: 50),
      TweenSequenceItem(
          tween: Tween(begin: -4.0, end: 0.0)
              .chain(CurveTween(curve: Curves.easeInOut)),
          weight: 50),
    ]).animate(_controller);

    _rotateAnimation = TweenSequence<double>([
      TweenSequenceItem(
          tween: Tween(begin: 0.0, end: -0.026)
              .chain(CurveTween(curve: Curves.easeInOut)),
          weight: 50), // ~1.5 deg
      TweenSequenceItem(
          tween: Tween(begin: -0.026, end: 0.0)
              .chain(CurveTween(curve: Curves.easeInOut)),
          weight: 50),
    ]).animate(_controller);

    if (widget.isAnimated) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _bobAnimation.value),
          child: Transform.rotate(
            angle: _rotateAnimation.value,
            child: SizedBox(
              width: widget.size,
              height: widget.size,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Shadow (outside of size container to match HTML filter)
                  Positioned(
                    bottom: -15,
                    left: widget.size * 0.1,
                    right: widget.size * 0.1,
                    child: Container(
                      height: widget.size * 0.25,
                      decoration: BoxDecoration(
                        color:
                            const Color(0x2E7F2600), // rgba(127, 38, 0, 0.18)
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),

                  // Mascot Body
                  Container(
                    width: widget.size,
                    height: widget.size,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border:
                          Border.all(color: const Color(0x4DA63A00), width: 3),
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFFD98D5A), Color(0xFFB55B2B)],
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x40802600),
                          offset: Offset(0, 10),
                          blurRadius: 25,
                        ),
                      ],
                    ),
                  ),

                  // Pot Top
                  Positioned(
                    top: -widget.size * 0.08,
                    left: widget.size * 0.2,
                    right: widget.size * 0.2,
                    child: Container(
                      height: widget.size * 0.29,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                            color: const Color(0x4D9A3B0C), width: 3),
                        gradient: const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFFCF8859), Color(0xFFB05A2B)],
                        ),
                      ),
                    ),
                  ),

                  // Eyes
                  _buildEye(left: widget.size * 0.18),
                  _buildEye(right: widget.size * 0.18),

                  // Brows
                  _buildBrow(
                      left: widget.size * 0.24, rotation: -0.24), // ~14 deg
                  _buildBrow(right: widget.size * 0.24, rotation: 0.24),

                  // Mouth
                  Positioned(
                    bottom: widget.size * 0.22,
                    left: widget.size * 0.31,
                    right: widget.size * 0.31,
                    child: Container(
                      height: widget.size * 0.16,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF5EA),
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(12),
                            bottom: Radius.circular(999)),
                        border: Border.all(
                            color: const Color(0x33712200), width: 2),
                      ),
                    ),
                  ),

                  // Legs
                  _buildLeg(
                      left: widget.size * 0.16, rotation: 0.31), // ~18 deg
                  _buildLeg(right: widget.size * 0.16, rotation: -0.31),

                  // Shoes
                  Positioned(
                    bottom: -widget.size * 0.01,
                    left: widget.size * 0.25,
                    right: widget.size * 0.25,
                    child: Container(
                      height: widget.size * 0.16,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F7FF),
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -widget.size * 0.02,
                    right: widget.size * 0.04,
                    child: Transform.rotate(
                      angle: -0.28, // ~16 deg
                      child: Container(
                        width: widget.size * 0.4,
                        height: widget.size * 0.25,
                        decoration: BoxDecoration(
                          color: const Color(0xFF426FA7),
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildEye({double? left, double? right}) {
    return Positioned(
      top: widget.size * 0.39,
      left: left,
      right: right,
      child: Container(
        width: widget.size * 0.1,
        height: widget.size * 0.1,
        decoration: const BoxDecoration(
          color: Color(0xFF4E1500),
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  Widget _buildBrow({double? left, double? right, required double rotation}) {
    return Positioned(
      top: widget.size * 0.32,
      left: left,
      right: right,
      child: Transform.rotate(
        angle: rotation,
        child: Container(
          width: widget.size * 0.16,
          height: widget.size * 0.06,
          decoration: BoxDecoration(
            color: const Color(0xFF5C1C00),
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
    );
  }

  Widget _buildLeg({double? left, double? right, required double rotation}) {
    return Positioned(
      bottom: -widget.size * 0.16,
      left: left,
      right: right,
      child: Transform.rotate(
        angle: rotation,
        child: Container(
          width: widget.size * 0.12,
          height: widget.size * 0.2,
          decoration: BoxDecoration(
            color: const Color(0xFF3D180E),
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
    );
  }
}
