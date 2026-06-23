import 'package:flutter/material.dart';

/// ลายใบไม้ตกแต่ง (watermark) สำหรับ header สีเขียว — สไตล์ Metaherb Mobile
/// วางเป็น layer ใน Stack (เต็มพื้นที่ header) ใต้เนื้อหา
class HeaderLeaves extends StatelessWidget {
  const HeaderLeaves({super.key});

  Widget _leaf(String name, double size, double opacity, double angle) {
    return Opacity(
      opacity: opacity,
      child: Transform.rotate(
        angle: angle,
        child: Image.asset(
          'assets/images/$name',
          width: size,
          height: size,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: ClipRect(
        child: Stack(
          children: [
            // ขวาสุด (มุม) — ใบใหญ่
            Positioned(
              top: -26.0,
              right: -18.0,
              child: _leaf('herb-leaf-d.png', 114.0, 0.36, 0.75),
            ),
            // กลางค่อนขวา (วางสูง)
            Positioned(
              top: 2.0,
              right: 122.0,
              child: _leaf('herb-leaf-c.png', 46.0, 0.20, -0.5),
            ),
            // กลางค่อนซ้าย (วางต่ำ)
            Positioned(
              top: 48.0,
              left: 142.0,
              child: _leaf('herb-leaf-c.png', 42.0, 0.18, 1.05),
            ),
            // ซ้ายสุด (มุม)
            Positioned(
              top: -8.0,
              left: -16.0,
              child: _leaf('herb-leaf-b.png', 70.0, 0.30, 2.35),
            ),
            // ── แถวล่าง (เติมพื้นที่ด้านล่าง — เห็นเด่นใน hero สูงเช่น login) ──
            Positioned(
              top: 116.0,
              right: -16.0,
              child: _leaf('herb-leaf-c.png', 94.0, 0.26, 1.6),
            ),
            Positioned(
              top: 168.0,
              left: -16.0,
              child: _leaf('herb-leaf-d.png', 86.0, 0.24, -0.8),
            ),
            Positioned(
              top: 214.0,
              right: 104.0,
              child: _leaf('herb-leaf-c.png', 46.0, 0.18, 0.4),
            ),
            Positioned(
              top: 146.0,
              left: 150.0,
              child: _leaf('herb-leaf-b.png', 44.0, 0.16, 1.2),
            ),
          ],
        ),
      ),
    );
  }
}
