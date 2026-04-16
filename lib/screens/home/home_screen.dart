import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/curved_header.dart';
import '../../widgets/custom_bottom_nav.dart';
import '../../widgets/monitoring_button.dart';
import '../../widgets/radar_background.dart';
import '../listening/listening_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
                const SizedBox(height: 20),

                SizedBox(
                  height: 360,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const RadarBackground(),
                      MonitoringButton(
                        onTap: () {
                          Navigator.push(
                            context,
                            PageRouteBuilder(
                              pageBuilder: (context, animation, secondaryAnimation) =>
                                  const ListeningScreen(),
                              transitionsBuilder:
                                  (context, animation, secondaryAnimation, child) {
                                final tween = Tween(begin: 0.0, end: 1.0)
                                    .chain(CurveTween(curve: Curves.easeInOut));
                                return FadeTransition(
                                  opacity: animation.drive(tween),
                                  child: child,
                                );
                              },
                            ),
                            
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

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
                const SizedBox(height: 95),
              ],
            ),
            const Align(
              alignment: Alignment.bottomCenter,
              child: CustomBottomNav(),
            ),
          ],
        ),
      ),
    );
  }
}