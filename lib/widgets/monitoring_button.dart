import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class MonitoringButton extends StatelessWidget {
  final VoidCallback? onTap;
  final String label;
  final IconData icon;

  const MonitoringButton({
    super.key,
    this.onTap,
    this.label = 'Tap to Start\nMonitoring',
    this.icon = Icons.mic_none_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 210,
        height: 210,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const RadialGradient(
            colors: [
              Color(0xFF7CA4F0),
              Color(0xFF4B78D1),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.secondaryBlue.withOpacity(0.28),
              blurRadius: 20,
              spreadRadius: 6,
            ),
          ],
        ),
        child: Center(
          child: Container(
            width: 164,
            height: 164,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF7FADF7),
                  Color(0xFF2D5DB7),
                ],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 58,
                  color: Colors.white,
                ),
                const SizedBox(height: 12),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                    height: 1.35,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}