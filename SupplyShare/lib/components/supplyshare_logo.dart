import 'package:material_ui/material_ui.dart';
import 'package:supplyshare/themes/app_colors.dart';

/// Premium vector logo and wordmark for SupplyShare.
class SupplyShareLogo extends StatelessWidget {
  const SupplyShareLogo({
    super.key,
    this.size = 48,
    this.showWordmark = true,
    this.showTagline = false,
    this.lightText = false,
  });

  final double size;
  final bool showWordmark;
  final bool showTagline;
  final bool lightText;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final primaryTextColor =
        lightText ? Colors.white : Theme.of(context).colorScheme.onSurface;
    final secondaryTextColor = lightText
        ? Colors.white.withValues(alpha: 0.78)
        : Theme.of(context).colorScheme.onSurfaceVariant;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: AppColors.logoGradient,
            borderRadius: BorderRadius.circular(size * 0.28),
            boxShadow: [
              BoxShadow(
                color: AppColors.rescueOrangeDeep.withValues(alpha: 0.35),
                blurRadius: size * 0.32,
                offset: Offset(0, size * 0.12),
              ),
            ],
          ),
          child: CustomPaint(
            painter: _SupplyShareMarkPainter(),
          ),
        ),
        if (showWordmark) ...[
          SizedBox(width: size * 0.28),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              RichText(
                text: TextSpan(
                  style: textTheme.titleLarge?.copyWith(
                    fontSize: size * 0.44,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                  children: [
                    TextSpan(
                      text: 'Supply',
                      style: TextStyle(color: primaryTextColor),
                    ),
                    const TextSpan(
                      text: 'Share',
                      style: TextStyle(color: AppColors.rescueOrange),
                    ),
                  ],
                ),
              ),
              if (showTagline)
                Text(
                  'DISASTER RELIEF NETWORK',
                  style: textTheme.labelSmall?.copyWith(
                    fontSize: (size * 0.19).clamp(9.0, 12.0),
                    letterSpacing: 1.2,
                    color: secondaryTextColor,
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _SupplyShareMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Outer subtle shield border
    final shieldPath = Path()
      ..moveTo(w * 0.5, h * 0.14)
      ..lineTo(w * 0.80, h * 0.26)
      ..lineTo(w * 0.80, h * 0.54)
      ..quadraticBezierTo(w * 0.80, h * 0.76, w * 0.5, h * 0.86)
      ..quadraticBezierTo(w * 0.20, h * 0.76, w * 0.20, h * 0.54)
      ..lineTo(w * 0.20, h * 0.26)
      ..close();

    final shieldPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill;
    canvas.drawPath(shieldPath, shieldPaint);

    // Supply crate / relief cross emblem
    final crossPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final barThickness = w * 0.15;
    final barLength = w * 0.44;
    final center = Offset(w * 0.5, h * 0.50);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: center,
          width: barLength,
          height: barThickness,
        ),
        Radius.circular(barThickness * 0.35),
      ),
      crossPaint,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: center,
          width: barThickness,
          height: barLength,
        ),
        Radius.circular(barThickness * 0.35),
      ),
      crossPaint,
    );

    // Relief teal beacon dot at top-right of emblem
    final beaconPaint = Paint()
      ..color = AppColors.reliefTealBright
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.73, h * 0.29), w * 0.075, beaconPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
