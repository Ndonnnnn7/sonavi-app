import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/curved_header.dart';
import '../result/detection_result_screen.dart';

class WaitProcessingScreen extends StatefulWidget {
  const WaitProcessingScreen({super.key});

  @override
  State<WaitProcessingScreen> createState() => _WaitProcessingScreenState();
}

class _WaitProcessingScreenState extends State<WaitProcessingScreen> {
  Timer? _resultTimer;

  @override
  void initState() {
    super.initState();

    _resultTimer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const DetectionResultScreen(),
        ),
      );
    });
  }

  @override
  void dispose() {
    _resultTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const CurvedHeader(),
            const SizedBox(height: 170),

            Center(
              child: SizedBox(
                width: 62,
                height: 62,
                child: CircularProgressIndicator(
                  strokeWidth: 6,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    const Color(0xFF6AA3FF).withOpacity(0.95),
                  ),
                  backgroundColor: const Color(0xFF6AA3FF).withOpacity(0.14),
                ),
              ),
            ),

            const SizedBox(height: 42),

            const Text(
              'Wait a second..',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1E232D),
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'AI was processing the audio',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Color(0xFF61708A),
              ),
            ),
          ],
        ),
      ),
    );
  }
}