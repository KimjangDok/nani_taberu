import 'package:flutter/material.dart';

class Animations {
  static Route createRoute(Widget page, int index) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        switch (index) {
          case 0: // 左へ移動
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            const curve = Curves.ease;
            var tween = Tween(
              begin: begin,
              end: end,
            ).chain(CurveTween(curve: curve));
            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          case 1: // 上へ移動
            const begin = Offset(0.0, 1.0);
            const end = Offset.zero;
            const curve = Curves.ease;
            var tween = Tween(
              begin: begin,
              end: end,
            ).chain(CurveTween(curve: curve));
            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          case 2: // フェードイン
            return FadeTransition(opacity: animation, child: child);
          case 3: // 拡張＋Elastic効果
            return ScaleTransition(
              scale: CurvedAnimation(
                parent: animation,
                curve: Curves.elasticOut,
              ),
              child: child,
            );
          case 4: // 回転＋拡張
            return RotationTransition(
              turns: animation,
              child: ScaleTransition(scale: animation, child: child),
            );
          case 5: // 上へ拡張
            return Align(
              child: SizeTransition(sizeFactor: animation, child: child),
            );
          case 6: // 右へ移動
            const begin = Offset(-1.0, 0.0);
            const end = Offset.zero;
            const curve = Curves.ease;
            var tween = Tween(
              begin: begin,
              end: end,
            ).chain(CurveTween(curve: curve));
            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          case 7: // 回転
            return RotationTransition(turns: animation, child: child);
          case 8: // 拡張＋フェードアウト
            return FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.0, end: 1.0).animate(
                  CurvedAnimation(parent: animation, curve: Curves.easeOut),
                ),
                child: child,
              ),
            );
          default:
            return FadeTransition(opacity: animation, child: child);
        }
      },
    );
  }
}

class SteamPainter extends CustomPainter {
  final double progress;

  SteamPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = Colors.grey
          .withOpacity(0.6 - (0.4 * progress)) // Fade out
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    final double waveOffset = progress * 20; // Move up

    _drawSteam(canvas, size.width * 0.2, size.height, waveOffset, paint);
    _drawSteam(canvas, size.width * 0.5, size.height + 10, waveOffset, paint);
    _drawSteam(canvas, size.width * 0.8, size.height + 5, waveOffset, paint);
  }

  void _drawSteam(
    Canvas canvas,
    double x,
    double startY,
    double offset,
    Paint paint,
  ) {
    final Path path = Path();
    double currentY = startY - offset;

    // Simple S-curve for steam
    path.moveTo(x, currentY);
    path.quadraticBezierTo(x + 10, currentY - 15, x, currentY - 30);

    // Draw only if within bounds (fading effect mostly handles visibility)
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant SteamPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
