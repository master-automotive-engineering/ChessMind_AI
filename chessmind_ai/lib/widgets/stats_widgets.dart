import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../theme/app_theme.dart';

class WeaknessRadarChart extends StatelessWidget {
  final Map<String, double> weaknesses;
  final double size;
  
  const WeaknessRadarChart({
    super.key,
    required this.weaknesses,
    this.size = 300,
  });
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: RadarChartPainter(weaknesses),
      ),
    );
  }
}

class RadarChartPainter extends CustomPainter {
  final Map<String, double> weaknesses;
  final int sides;
  
  RadarChartPainter(this.weaknesses) : sides = weaknesses.length;
  
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 40;
    
    // Draw grid circles
    final gridPaint = Paint()
      ..color = ChessMindTheme.darkCard.withOpacity(0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    
    for (int i = 1; i <= 4; i++) {
      canvas.drawCircle(
        center,
        radius * i / 4,
        gridPaint,
      );
    }
    
    // Draw axes
    final axisPaint = Paint()
      ..color = ChessMindTheme.darkTextSecondary.withOpacity(0.3)
      ..strokeWidth = 1;
    
    for (int i = 0; i < sides; i++) {
      final angle = (2 * math.pi * i / sides) - math.pi / 2;
      final endPoint = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      canvas.drawLine(center, endPoint, axisPaint);
    }
    
    // Draw data polygon
    final dataPoints = <Offset>[];
    final labelPositions = <Offset>[];
    
    for (int i = 0; i < sides; i++) {
      final angle = (2 * math.pi * i / sides) - math.pi / 2;
      final value = weaknesses.values.elementAt(i);
      final point = Offset(
        center.dx + radius * value * math.cos(angle),
        center.dy + radius * value * math.sin(angle),
      );
      dataPoints.add(point);
      
      // Label position (slightly outside the radar)
      labelPositions.add(Offset(
        center.dx + (radius + 20) * math.cos(angle),
        center.dy + (radius + 20) * math.sin(angle),
      ));
    }
    
    // Draw filled area
    final fillPaint = Paint()
      ..color = ChessMindTheme.primaryColor.withOpacity(0.3)
      ..style = PaintingStyle.fill;
    
    final path = Path();
    if (dataPoints.isNotEmpty) {
      path.moveTo(dataPoints[0].dx, dataPoints[0].dy);
      for (final point in dataPoints.skip(1)) {
        path.lineTo(point.dx, point.dy);
      }
      path.close();
    }
    canvas.drawPath(path, fillPaint);
    
    // Draw outline
    final outlinePaint = Paint()
      ..color = ChessMindTheme.primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawPath(path, outlinePaint);
    
    // Draw points
    final pointPaint = Paint()
      ..color = ChessMindTheme.accentColor
      ..style = PaintingStyle.fill;
    
    for (final point in dataPoints) {
      canvas.drawCircle(point, 4, pointPaint);
    }
    
    // Draw labels
    final textPainter = TextPainter(
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    );
    
    final labels = weaknesses.keys.toList();
    for (int i = 0; i < labels.length; i++) {
      textPainter.text = TextSpan(
        text: _truncateLabel(labels[i]),
        style: const TextStyle(
          color: ChessMindTheme.darkText,
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      );
      textPainter.layout();
      
      final offset = labelPositions[i];
      textPainter.paint(
        canvas,
        Offset(
          offset.dx - textPainter.width / 2,
          offset.dy - textPainter.height / 2,
        ),
      );
    }
  }
  
  String _truncateLabel(String label) {
    if (label.length > 12) {
      return '${label.substring(0, 10)}...';
    }
    return label;
  }
  
  @override
  bool shouldRepaint(covariant RadarChartPainter oldDelegate) {
    return oldDelegate.weaknesses != weaknesses;
  }
}

class ProgressRingWidget extends StatelessWidget {
  final double progress;
  final double size;
  final Color? color;
  final String? label;
  final String? subtitle;
  
  const ProgressRingWidget({
    super.key,
    required this.progress,
    this.size = 120,
    this.color,
    this.label,
    this.subtitle,
  });
  
  @override
  Widget build(BuildContext context) {
    final actualColor = color ?? ChessMindTheme.primaryColor;
    
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background ring
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: 1.0,
              strokeWidth: 8,
              backgroundColor: Colors.grey[800],
              valueColor: AlwaysStoppedAnimation<Color>(Colors.grey[800]!),
            ),
          ),
          // Progress ring
          SizedBox(
            width: size,
            height: size,
            child: Transform.rotate(
              angle: -math.pi / 2,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 8,
                backgroundColor: Colors.transparent,
                valueColor: AlwaysStoppedAnimation<Color>(actualColor),
              ),
            ),
          ),
          // Center text
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (label != null)
                Text(
                  label!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: ChessMindTheme.darkText,
                  ),
                ),
              Text(
                '${(progress * 100).toInt()}%',
                style: TextStyle(
                  fontSize: size / 5,
                  fontWeight: FontWeight.bold,
                  color: actualColor,
                ),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: TextStyle(
                    fontSize: 10,
                    color: ChessMindTheme.darkTextSecondary,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class StatCardWidget extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color? color;
  final String? trend;
  final bool trendPositive;
  
  const StatCardWidget({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.color,
    this.trend,
    this.trendPositive = true,
  });
  
  @override
  Widget build(BuildContext context) {
    final actualColor = color ?? ChessMindTheme.primaryColor;
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: actualColor, size: 24),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      color: ChessMindTheme.darkTextSecondary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: ChessMindTheme.darkText,
              ),
            ),
            if (trend != null) ...[
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    trendPositive ? Icons.trending_up : Icons.trending_down,
                    size: 16,
                    color: trendPositive 
                        ? ChessMindTheme.successColor 
                        : ChessMindTheme.errorColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    trend!,
                    style: TextStyle(
                      fontSize: 12,
                      color: trendPositive 
                          ? ChessMindTheme.successColor 
                          : ChessMindTheme.errorColor,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
