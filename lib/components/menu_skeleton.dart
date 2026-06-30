import 'package:flutter/material.dart';

/// Skeleton loading สำหรับรายการเมนู (shimmer placeholder)
/// ใช้แสดงระหว่างรอข้อมูลเมนูโหลด — เลย์เอาต์ตรงกับการ์ดจริง
/// (กริด 2 คอลัมน์, childAspectRatio 0.86, ระยะห่าง 12)
class MenuSkeleton extends StatefulWidget {
  const MenuSkeleton({super.key, this.itemCount = 6});

  /// จำนวนการ์ด placeholder
  final int itemCount;

  @override
  State<MenuSkeleton> createState() => _MenuSkeletonState();
}

class _MenuSkeletonState extends State<MenuSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1300),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // placeholder เป็นภาพตกแต่งล้วน → ตัดออกจาก semantics tree
    // (กัน assertion ของ ShaderMask + semantics ของ GridView ด้วย)
    return ExcludeSemantics(
      child: _Shimmer(
        controller: _controller,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          // หัวข้อ section (placeholder)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 12.0),
            child: Row(
              children: [
                _box(120.0, 18.0, radius: 6.0),
                const SizedBox(width: 8.0),
                _box(54.0, 14.0, radius: 6.0),
              ],
            ),
          ),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12.0,
            crossAxisSpacing: 12.0,
            childAspectRatio: 0.86,
            padding: EdgeInsets.zero,
            children: List.generate(widget.itemCount, (_) => const _SkeletonCard()),
          ),
          ],
        ),
      ),
    );
  }

  Widget _box(double w, double h, {double radius = 8.0}) => Container(
        width: w,
        height: h,
        decoration: BoxDecoration(
          color: const Color(0xFFE9ECEF),
          borderRadius: BorderRadius.circular(radius),
        ),
      );
}

/// การ์ด placeholder รูปทรงเดียวกับ ProductComponentSaleWidget
class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 10.0,
            offset: Offset(0.0, 4.0),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // พื้นที่รูปสินค้า
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFE9ECEF),
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
          ),
          const SizedBox(height: 12.0),
          // ชื่อเมนู
          _line(widthFactor: 0.8, height: 14.0),
          const SizedBox(height: 8.0),
          // ราคา
          _line(widthFactor: 0.45, height: 12.0),
        ],
      ),
    );
  }

  Widget _line({required double widthFactor, required double height}) =>
      FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: widthFactor,
        child: Container(
          height: height,
          decoration: BoxDecoration(
            color: const Color(0xFFE9ECEF),
            borderRadius: BorderRadius.circular(6.0),
          ),
        ),
      );
}

/// เอฟเฟกต์ shimmer — กวาดไฮไลต์ผ่านรูปทรงสีเทาทั้งหมด
class _Shimmer extends StatelessWidget {
  const _Shimmer({required this.controller, required this.child});

  final AnimationController controller;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final slide = (controller.value * 2.0) - 1.0; // -1.0 → 1.0
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (rect) {
            return LinearGradient(
              begin: Alignment(slide - 1.0, 0.0),
              end: Alignment(slide + 1.0, 0.0),
              colors: const [
                Color(0xFFE9ECEF),
                Color(0xFFF6F8FA),
                Color(0xFFE9ECEF),
              ],
              stops: const [0.35, 0.5, 0.65],
            ).createShader(rect);
          },
          child: child,
        );
      },
      child: child,
    );
  }
}
