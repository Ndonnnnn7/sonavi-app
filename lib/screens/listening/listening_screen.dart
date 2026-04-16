import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/curved_header.dart';
import '../../widgets/radar_background.dart';
import '../processing/wait_processing_screen.dart';

const double topGap = 20;
const double radarAreaHeight = 360;
const double textGap = 28;
const double bottomSafeGap = 95;

class ListeningScreen extends StatefulWidget {
  const ListeningScreen({super.key});

  @override
  State<ListeningScreen> createState() => _ListeningScreenState();
}

class _ListeningScreenState extends State<ListeningScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _nextScreenTimer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();

    _nextScreenTimer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const WaitProcessingScreen(),
        ),
      );
    });
  }

  @override
  void dispose() {
    _nextScreenTimer?.cancel();
    _controller.dispose();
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
            Column(
              children: [
                const CurvedHeader(),
                const SizedBox(height: topGap),
                SizedBox(
                  height: radarAreaHeight,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const RadarBackground(),
                      AnimatedBuilder(
                        animation: _controller,
                        builder: (context, child) {
                          final glow = 0.85 + (_controller.value * 0.35);

                          return Container(
                            width: 255 * glow,
                            height: 255 * glow,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF5C8EEB).withOpacity(0.22),
                                  blurRadius: 36,
                                  spreadRadius: 26,
                                ),
                                BoxShadow(
                                  color: const Color(0xFF5C8EEB).withOpacity(0.14),
                                  blurRadius: 70,
                                  spreadRadius: 40,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      Container(
                        width: 210,
                        height: 210,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              Color(0xFF7CA4F0),
                              Color(0xFF4B78D1),
                            ],
                          ),
                        ),
                        child: Center(
                          child: Container(
                            width: 164,
                            height: 164,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color(0xFF8FB5F7),
                                  Color(0xFF5E87D8),
                                ],
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AnimatedBuilder(
                                  animation: _controller,
                                  builder: (context, child) {
                                    return _ListeningBars(
                                      progress: _controller.value,
                                    );
                                  },
                                ),
                                const SizedBox(height: 12),
                                const Text(
                                  'Listening',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: textGap),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Text(
                    'AI will automatically detect Indoor\nand Outdoor Sounds',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      height: 1.55,
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const Spacer(),
                const SizedBox(height: bottomSafeGap),
              ],
            ),
            Positioned(
              bottom: 28,
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 74,
                    height: 74,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.red.withOpacity(0.28),
                          blurRadius: 18,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 34,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ListeningBars extends StatelessWidget {
  final double progress;

  const _ListeningBars({required this.progress});

  @override
  Widget build(BuildContext context) {
    double barHeight(int index) {
      final value =
          (math.sin((progress * 2 * math.pi) + (index * 0.8)) + 1) / 2;
      return 16 + (value * 22);
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        final height = barHeight(index);
        final isCenter = index == 2;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 120),
            width: isCenter ? 12 : 10,
            height: height,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }),
    );
  }
}