import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/curved_header.dart';
import '../../widgets/custom_bottom_nav.dart';
import '../home/home_screen.dart';
import '../../core/routes/app_route_transition.dart';

class DetectionResultScreen extends StatefulWidget {
  const DetectionResultScreen({super.key});

  @override
  State<DetectionResultScreen> createState() => _DetectionResultScreenState();
}

class _DetectionResultScreenState extends State<DetectionResultScreen>
    with SingleTickerProviderStateMixin {
  Timer? _alertPulseTimer;
  late final AnimationController _glowController;

  @override
  void initState() {
    super.initState();

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _startAlertLoop();
  }

  Future<void> _startAlertLoop() async {
    await _playAlertPulse();

    _alertPulseTimer = Timer.periodic(const Duration(seconds: 3), (_) async {
      await _playAlertPulse();
    });
  }

  Future<void> _playAlertPulse() async {
    if (!mounted) return;

    _glowController.forward(from: 0);

    final hasVibrator = await Vibration.hasVibrator();
    if (hasVibrator != true) return;

    final hasCustomSupport = await Vibration.hasCustomVibrationsSupport();

    if (hasCustomSupport == true) {
      await Vibration.vibrate(
        pattern: [0, 180, 90, 260],
      );
    } else {
      await Vibration.vibrate(duration: 350);
    }
  }

  Future<void> _stopAllVibration() async {
    _alertPulseTimer?.cancel();
    await Vibration.cancel();
  }

  @override
  void dispose() {
    _alertPulseTimer?.cancel();
    _glowController.dispose();
    Vibration.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            _PulseGlowCircle(
              animation: _glowController,
              top: 88,
              left: -92,
              size: 250,
              color: const Color(0xFFE4C33F),
              moveX: -8,
              moveY: 6,
              maxScale: 0.12,
              baseOpacity: 0.72,
              extraOpacity: 0.16,
            ),
            _PulseGlowCircle(
              animation: _glowController,
              top: 110,
              left: 18,
              size: 235,
              color: const Color(0xFFE8D7A2),
              moveX: 8,
              moveY: -4,
              maxScale: 0.08,
              baseOpacity: 0.72,
              extraOpacity: 0.14,
            ),
            Column(
              children: [
                const CurvedHeader(),
                const SizedBox(height: 26),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD0A300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.warning_amber_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Monitoring Environment (45db)',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 34),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 30),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.92),
                      borderRadius: BorderRadius.circular(26),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 96,
                          height: 96,
                          decoration: const BoxDecoration(
                            color: Color(0xFFD0A300),
                            shape: BoxShape.circle,
                          ),
                          child: const Center(
                            child: Text(
                              '📢',
                              style: TextStyle(fontSize: 46),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'Horn Vehicle Detected!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFFC89A00),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Look around you, many vehicle in your\narea',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            height: 1.5,
                            color: Color(0xFF61708A),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                const SizedBox(height: 95),
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: CustomBottomNav(
                onCenterTap: () async {
                  await _stopAllVibration();

                  if (!mounted) return;
                  Navigator.of(context).pushAndRemoveUntil(
                    AppRouteTransition.fadeScale(const HomeScreen()),
                    (route) => false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PulseGlowCircle extends StatelessWidget {
  final Animation<double> animation;
  final double top;
  final double left;
  final double size;
  final Color color;
  final double moveX;
  final double moveY;
  final double maxScale;
  final double baseOpacity;
  final double extraOpacity;

  const _PulseGlowCircle({
    required this.animation,
    required this.top,
    required this.left,
    required this.size,
    required this.color,
    required this.moveX,
    required this.moveY,
    required this.maxScale,
    required this.baseOpacity,
    required this.extraOpacity,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      left: left,
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, child) {
          final pulse = math.sin(animation.value * math.pi);

          return Transform.translate(
            offset: Offset(moveX * pulse, moveY * pulse),
            child: Transform.scale(
              scale: 1 + (maxScale * pulse),
              child: Opacity(
                opacity: (baseOpacity + (extraOpacity * pulse)).clamp(0.0, 1.0),
                child: Container(
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color,
                    boxShadow: [
                      BoxShadow(
                        color: color.withOpacity(0.14 + (0.18 * pulse)),
                        blurRadius: 28 + (24 * pulse),
                        spreadRadius: 6 + (12 * pulse),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}