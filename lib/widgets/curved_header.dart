import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class CurvedHeader extends StatelessWidget {
  const CurvedHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: HeaderClipper(),
      child: Container(
        height: 150,
        width: double.infinity,
        decoration: const BoxDecoration(color: AppColors.primaryBlue),
        child: Stack(
          children: [
            Positioned(
              top: -55,
              left: -40,
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.06),
                ),
              ),
            ),
            Positioned(
              top: -30,
              left: 30,
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.04),
                ),
              ),
            ),
            const Center(
              child: Padding(
                padding: EdgeInsets.only(top: 10),
                child: Text(
                  'Sonavi AI',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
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

class HeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    // Mulai menggambar dari kiri atas ke kiri bawah
    // Kurangi tinggi sedikit (misal 35) sebagai titik awal lengkungan di sisi kiri
    path.lineTo(0, size.height - 35);

    // Membuat satu lengkungan penuh yang ditarik ke bawah tepat di tengah
    path.quadraticBezierTo(
      size.width * 0.5, // Titik kontrol X (Tepat di tengah)
      size.height +
          15, // Titik kontrol Y (Ditarik melebihi batas bawah agar melengkung sempurna)
      size.width, // Titik akhir X (Di ujung kanan)
      size.height -
          35, // Titik akhir Y (Tinggi yang sama dengan sisi kiri agar simetris)
    );

    // Tarik garis lurus ke ujung kanan atas
    path.lineTo(size.width, 0);

    // Tutup path kembali ke titik awal (kiri atas)
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
